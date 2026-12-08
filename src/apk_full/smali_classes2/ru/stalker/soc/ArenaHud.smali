.class final Lru/stalker/soc/ArenaHud;
.super Landroid/view/View;
.source "ArenaHud.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/soc/ArenaHud$Engine;,
        Lru/stalker/soc/ArenaHud$Ann;,
        Lru/stalker/soc/ArenaHud$Kill;
    }
.end annotation


# static fields
.field static final ASH:I = -0x656a76

.field static final BONE:I = -0x12192a

.field static final GOLD:I = -0x163b96

.field static final NOTICES_FULL:I = 0x1

.field static final NOTICES_OFF:I = 0x2

.field static final NOTICES_SHORT:I = 0x0

.field static final PREF_BATTLE_NOTICES:Ljava/lang/String; = "battle_notices"

.field static final RED:I = -0xb4c2


# instance fields
.field private final active:[Z

.field private alive:Z

.field private final anns:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lru/stalker/soc/ArenaHud$Ann;",
            ">;"
        }
    .end annotation
.end field

.field private final badges:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private final board:Landroid/graphics/RectF;

.field private final busy:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation
.end field

.field private final colorIdx:[I

.field private deadAt:J

.field private final dist:[F

.field private final dp:F

.field private final emblem:[I

.field private ended:Z

.field private final engine:Lru/stalker/soc/ArenaHud$Engine;

.field private final feed:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lru/stalker/soc/ArenaHud$Kill;",
            ">;"
        }
    .end annotation
.end field

.field private final glow:Landroid/graphics/Paint;

.field private have:Z

.field private final here:[I

.field private killedBy:Ljava/lang/String;

.field private killedByTeam:I

.field private killedWith:Ljava/lang/String;

.field private final lastKiller:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private left:I

.field private limit:I

.field private myName:Ljava/lang/String;

.field private myTeam:I

.field private final n1:[I

.field private final n2:[I

.field private nPts:I

.field private final names:[[Ljava/lang/String;

.field private final notices:I

.field private final owner:[I

.field private final p:Landroid/graphics/Paint;

.field private final path:Landroid/graphics/Path;

.field private phase:I

.field private final prog:[I

.field private final rf:Landroid/graphics/RectF;

.field private round:I

.field private roundAt:J

.field private running:Z

.field private s1:I

.field private s2:I

.field private safe:Z

.field private final solid:Landroid/graphics/Paint;

.field private final sx:[F

.field private final sy:[F

.field private tdm:Z

.field private final teamColor:[I

.field private final teamName:[Ljava/lang/String;

.field private final tick:Ljava/lang/Runnable;

.field private timeLimit:I

.field private final tmp:Landroid/graphics/RectF;

.field private final tp:Landroid/graphics/Paint;

.field private variant:Ljava/lang/String;

.field private final vis:[Z

.field private wasAlive:Z

.field private waveAt:J


# direct methods
.method static bridge synthetic -$$Nest$fgetengine(Lru/stalker/soc/ArenaHud;)Lru/stalker/soc/ArenaHud$Engine;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/ArenaHud;->engine:Lru/stalker/soc/ArenaHud$Engine;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgethave(Lru/stalker/soc/ArenaHud;)Z
    .locals 0

    iget-boolean p0, p0, Lru/stalker/soc/ArenaHud;->have:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetrunning(Lru/stalker/soc/ArenaHud;)Z
    .locals 0

    iget-boolean p0, p0, Lru/stalker/soc/ArenaHud;->running:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$mparse(Lru/stalker/soc/ArenaHud;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/soc/ArenaHud;->parse(Ljava/lang/String;)V

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IIIILru/stalker/soc/ArenaHud$Engine;)V
    .locals 10

    .line 112
    invoke-direct/range {p0 .. p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    const/4 v0, 0x3

    .line 62
    new-array v1, v0, [Ljava/lang/String;

    iput-object v1, p0, Lru/stalker/soc/ArenaHud;->teamName:[Ljava/lang/String;

    .line 63
    new-array v2, v0, [I

    iput-object v2, p0, Lru/stalker/soc/ArenaHud;->teamColor:[I

    const/4 v3, -0x1

    .line 64
    filled-new-array {v3, v3, v3}, [I

    move-result-object v4

    iput-object v4, p0, Lru/stalker/soc/ArenaHud;->emblem:[I

    .line 65
    filled-new-array {v3, v3, v3}, [I

    move-result-object v5

    iput-object v5, p0, Lru/stalker/soc/ArenaHud;->colorIdx:[I

    .line 67
    new-instance v6, Landroid/graphics/Paint;

    invoke-direct {v6, v0}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v6, p0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    new-instance v0, Landroid/graphics/Paint;

    const/4 v6, 0x1

    invoke-direct {v0, v6}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/soc/ArenaHud;->tp:Landroid/graphics/Paint;

    .line 68
    new-instance v7, Landroid/graphics/Paint;

    invoke-direct {v7, v6}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v7, p0, Lru/stalker/soc/ArenaHud;->glow:Landroid/graphics/Paint;

    new-instance v7, Landroid/graphics/Paint;

    invoke-direct {v7, v6}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v7, p0, Lru/stalker/soc/ArenaHud;->solid:Landroid/graphics/Paint;

    .line 69
    new-instance v7, Landroid/graphics/RectF;

    invoke-direct {v7}, Landroid/graphics/RectF;-><init>()V

    iput-object v7, p0, Lru/stalker/soc/ArenaHud;->rf:Landroid/graphics/RectF;

    new-instance v7, Landroid/graphics/RectF;

    invoke-direct {v7}, Landroid/graphics/RectF;-><init>()V

    iput-object v7, p0, Lru/stalker/soc/ArenaHud;->tmp:Landroid/graphics/RectF;

    .line 70
    new-instance v7, Landroid/graphics/Path;

    invoke-direct {v7}, Landroid/graphics/Path;-><init>()V

    iput-object v7, p0, Lru/stalker/soc/ArenaHud;->path:Landroid/graphics/Path;

    .line 71
    new-instance v7, Ljava/util/HashMap;

    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    iput-object v7, p0, Lru/stalker/soc/ArenaHud;->badges:Ljava/util/Map;

    .line 75
    iput-boolean v6, p0, Lru/stalker/soc/ArenaHud;->tdm:Z

    .line 77
    iput-boolean v6, p0, Lru/stalker/soc/ArenaHud;->alive:Z

    iput-boolean v6, p0, Lru/stalker/soc/ArenaHud;->wasAlive:Z

    .line 78
    const-string v7, "peredel"

    iput-object v7, p0, Lru/stalker/soc/ArenaHud;->variant:Ljava/lang/String;

    const-string v7, ""

    iput-object v7, p0, Lru/stalker/soc/ArenaHud;->myName:Ljava/lang/String;

    const/16 v7, 0x8

    .line 79
    new-array v8, v7, [I

    iput-object v8, p0, Lru/stalker/soc/ArenaHud;->owner:[I

    new-array v8, v7, [I

    iput-object v8, p0, Lru/stalker/soc/ArenaHud;->prog:[I

    new-array v8, v7, [I

    iput-object v8, p0, Lru/stalker/soc/ArenaHud;->n1:[I

    new-array v8, v7, [I

    iput-object v8, p0, Lru/stalker/soc/ArenaHud;->n2:[I

    new-array v8, v7, [I

    iput-object v8, p0, Lru/stalker/soc/ArenaHud;->here:[I

    .line 80
    new-array v8, v7, [F

    iput-object v8, p0, Lru/stalker/soc/ArenaHud;->sx:[F

    new-array v8, v7, [F

    iput-object v8, p0, Lru/stalker/soc/ArenaHud;->sy:[F

    new-array v8, v7, [F

    iput-object v8, p0, Lru/stalker/soc/ArenaHud;->dist:[F

    .line 81
    new-array v8, v7, [Z

    iput-object v8, p0, Lru/stalker/soc/ArenaHud;->vis:[Z

    new-array v7, v7, [Z

    fill-array-data v7, :array_0

    iput-object v7, p0, Lru/stalker/soc/ArenaHud;->active:[Z

    .line 86
    new-instance v7, Ljava/util/HashMap;

    invoke-direct {v7}, Ljava/util/HashMap;-><init>()V

    iput-object v7, p0, Lru/stalker/soc/ArenaHud;->lastKiller:Ljava/util/Map;

    .line 102
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    iput-object v7, p0, Lru/stalker/soc/ArenaHud;->feed:Ljava/util/List;

    .line 103
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    iput-object v7, p0, Lru/stalker/soc/ArenaHud;->anns:Ljava/util/List;

    .line 107
    new-instance v7, Ljava/util/ArrayList;

    invoke-direct {v7}, Ljava/util/ArrayList;-><init>()V

    iput-object v7, p0, Lru/stalker/soc/ArenaHud;->busy:Ljava/util/List;

    .line 108
    new-instance v7, Landroid/graphics/RectF;

    invoke-direct {v7}, Landroid/graphics/RectF;-><init>()V

    iput-object v7, p0, Lru/stalker/soc/ArenaHud;->board:Landroid/graphics/RectF;

    .line 137
    new-instance v7, Lru/stalker/soc/ArenaHud$1;

    invoke-direct {v7, p0}, Lru/stalker/soc/ArenaHud$1;-><init>(Lru/stalker/soc/ArenaHud;)V

    iput-object v7, p0, Lru/stalker/soc/ArenaHud;->tick:Ljava/lang/Runnable;

    move-object/from16 v7, p9

    .line 113
    iput-object v7, p0, Lru/stalker/soc/ArenaHud;->engine:Lru/stalker/soc/ArenaHud$Engine;

    .line 114
    const-string v7, "launcher"

    const/4 v8, 0x4

    invoke-virtual {p1, v7, v8}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v7

    .line 115
    const-string v8, "battle_notices"

    const/4 v9, 0x0

    invoke-interface {v7, v8, v9}, Landroid/content/SharedPreferences;->getInt(Ljava/lang/String;I)I

    move-result v7

    const/4 v8, 0x2

    if-eq v7, v6, :cond_1

    if-ne v7, v8, :cond_0

    goto :goto_0

    :cond_0
    move v7, v9

    .line 116
    :cond_1
    :goto_0
    iput v7, p0, Lru/stalker/soc/ArenaHud;->notices:I

    .line 117
    invoke-static {p2}, Lru/stalker/soc/ArenaHud;->pointNames(Ljava/lang/String;)[[Ljava/lang/String;

    move-result-object p2

    iput-object p2, p0, Lru/stalker/soc/ArenaHud;->names:[[Ljava/lang/String;

    if-eqz p3, :cond_2

    .line 118
    invoke-virtual {p3}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_2

    goto :goto_1

    :cond_2
    const-string p3, "\u0421\u0432\u043e\u0431\u043e\u0434\u0430"

    :goto_1
    aput-object p3, v1, v6

    if-eqz p4, :cond_3

    .line 119
    invoke-virtual {p4}, Ljava/lang/String;->isEmpty()Z

    move-result p2

    if-nez p2, :cond_3

    goto :goto_2

    :cond_3
    const-string p4, "\u041d\u0430\u0451\u043c\u043d\u0438\u043a\u0438"

    :goto_2
    aput-object p4, v1, v8

    const p2, -0x46413e

    .line 120
    aput p2, v2, v9

    if-ltz p6, :cond_4

    .line 121
    invoke-static/range {p6 .. p6}, Lru/stalker/soc/SocialArt;->clanColor(I)I

    move-result p2

    goto :goto_3

    :cond_4
    const p2, -0x842796

    :goto_3
    aput p2, v2, v6

    const p2, -0xa55101

    if-ltz p8, :cond_5

    .line 122
    invoke-static/range {p8 .. p8}, Lru/stalker/soc/SocialArt;->clanColor(I)I

    move-result p3

    goto :goto_4

    :cond_5
    move p3, p2

    :goto_4
    aput p3, v2, v8

    .line 123
    aget p4, v2, v6

    if-ne p4, p3, :cond_6

    aput p2, v2, v8

    :cond_6
    if-ltz p6, :cond_7

    move p2, p5

    goto :goto_5

    :cond_7
    move p2, v3

    .line 124
    :goto_5
    aput p2, v4, v6

    if-ltz p8, :cond_8

    move/from16 v3, p7

    .line 125
    :cond_8
    aput v3, v4, v8

    .line 126
    aput p6, v5, v6

    .line 127
    aput p8, v5, v8

    .line 128
    invoke-virtual {p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object p1

    invoke-virtual {p1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p1

    iget p1, p1, Landroid/util/DisplayMetrics;->density:F

    iput p1, p0, Lru/stalker/soc/ArenaHud;->dp:F

    .line 129
    sget-object p1, Lru/stalker/soc/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 130
    invoke-virtual {p0, v9}, Lru/stalker/soc/ArenaHud;->setWillNotDraw(Z)V

    .line 131
    invoke-virtual {p0, v9}, Lru/stalker/soc/ArenaHud;->setClickable(Z)V

    .line 132
    invoke-virtual {p0, v9}, Lru/stalker/soc/ArenaHud;->setFocusable(Z)V

    return-void

    :array_0
    .array-data 1
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
        0x1t
    .end array-data
.end method

.method private static alpha(IF)I
    .locals 2

    .line 470
    invoke-static {p0}, Landroid/graphics/Color;->alpha(I)I

    move-result v0

    int-to-float v0, v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-static {v1, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    const/4 v1, 0x0

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    mul-float/2addr v0, p1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v0

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v1

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    invoke-static {p1, v0, v1, p0}, Landroid/graphics/Color;->argb(IIII)I

    move-result p0

    return p0
.end method

.method private ann(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IJZ)V
    .locals 2

    .line 269
    new-instance v0, Lru/stalker/soc/ArenaHud$Ann;

    const/4 v1, 0x0

    invoke-direct {v0, v1}, Lru/stalker/soc/ArenaHud$Ann;-><init>(Lru/stalker/soc/ArenaHud-IA;)V

    .line 270
    iput-object p1, v0, Lru/stalker/soc/ArenaHud$Ann;->badge:Ljava/lang/String;

    .line 271
    iput-object p2, v0, Lru/stalker/soc/ArenaHud$Ann;->big:Ljava/lang/String;

    .line 272
    iput-object p3, v0, Lru/stalker/soc/ArenaHud$Ann;->small:Ljava/lang/String;

    .line 273
    iput p4, v0, Lru/stalker/soc/ArenaHud$Ann;->color:I

    .line 274
    iput-wide p5, v0, Lru/stalker/soc/ArenaHud$Ann;->dur:J

    .line 275
    iput-boolean p7, v0, Lru/stalker/soc/ArenaHud$Ann;->major:Z

    if-eqz p7, :cond_1

    .line 278
    iget-object p1, p0, Lru/stalker/soc/ArenaHud;->anns:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    xor-int/lit8 p1, p1, 0x1

    .line 279
    :goto_0
    iget-object p2, p0, Lru/stalker/soc/ArenaHud;->anns:Ljava/util/List;

    invoke-interface {p2}, Ljava/util/List;->size()I

    move-result p2

    if-ge p1, p2, :cond_0

    iget-object p2, p0, Lru/stalker/soc/ArenaHud;->anns:Ljava/util/List;

    invoke-interface {p2, p1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Lru/stalker/soc/ArenaHud$Ann;

    iget-boolean p2, p2, Lru/stalker/soc/ArenaHud$Ann;->major:Z

    if-eqz p2, :cond_0

    add-int/lit8 p1, p1, 0x1

    goto :goto_0

    .line 280
    :cond_0
    iget-object p2, p0, Lru/stalker/soc/ArenaHud;->anns:Ljava/util/List;

    invoke-interface {p2, p1, v0}, Ljava/util/List;->add(ILjava/lang/Object;)V

    goto :goto_1

    .line 281
    :cond_1
    iget-object p1, p0, Lru/stalker/soc/ArenaHud;->anns:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 282
    :goto_1
    iget-object p1, p0, Lru/stalker/soc/ArenaHud;->anns:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    const/4 p2, 0x5

    if-le p1, p2, :cond_2

    iget-object p1, p0, Lru/stalker/soc/ArenaHud;->anns:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p2

    add-int/lit8 p2, p2, -0x1

    invoke-interface {p1, p2}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    goto :goto_1

    :cond_2
    return-void
.end method

.method private badge(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 4

    const-string v0, "cb_b_"

    const/4 v1, 0x0

    if-nez p1, :cond_0

    return-object v1

    .line 163
    :cond_0
    iget-object v2, p0, Lru/stalker/soc/ArenaHud;->badges:Ljava/util/Map;

    invoke-interface {v2, p1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v0, p0, Lru/stalker/soc/ArenaHud;->badges:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Bitmap;

    return-object p1

    .line 165
    :cond_1
    :try_start_0
    invoke-virtual {p0}, Lru/stalker/soc/ArenaHud;->getContext()Landroid/content/Context;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Lru/stalker/soc/SocialArt;->res(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 166
    :catchall_0
    iget-object v0, p0, Lru/stalker/soc/ArenaHud;->badges:Ljava/util/Map;

    invoke-interface {v0, p1, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v1
.end method

.method private banner(Landroid/graphics/Canvas;IFFF)V
    .locals 23

    move-object/from16 v0, p0

    move/from16 v12, p2

    move/from16 v13, p3

    .line 515
    iget-object v1, v0, Lru/stalker/soc/ArenaHud;->emblem:[I

    aget v1, v1, v12

    const/4 v14, 0x0

    if-ltz v1, :cond_0

    .line 517
    :try_start_0
    invoke-virtual {v0}, Lru/stalker/soc/ArenaHud;->getContext()Landroid/content/Context;

    move-result-object v2

    const/high16 v1, 0x40000000    # 2.0f

    div-float v1, p5, v1

    sub-float v3, v13, v1

    sub-float v4, p4, v1

    iget-object v1, v0, Lru/stalker/soc/ArenaHud;->emblem:[I

    aget v7, v1, v12

    iget-object v1, v0, Lru/stalker/soc/ArenaHud;->colorIdx:[I

    aget v8, v1, v12

    iget-object v9, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    iget-object v10, v0, Lru/stalker/soc/ArenaHud;->tmp:Landroid/graphics/RectF;

    iget-object v11, v0, Lru/stalker/soc/ArenaHud;->path:Landroid/graphics/Path;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    move/from16 v6, p5

    move-object/from16 v1, p1

    move/from16 v5, p5

    :try_start_1
    invoke-static/range {v1 .. v11}, Lru/stalker/soc/SocialViews$Hex;->draw(Landroid/graphics/Canvas;Landroid/content/Context;FFFFIILandroid/graphics/Paint;Landroid/graphics/RectF;Landroid/graphics/Path;)V

    .line 518
    iget-object v2, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v14}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 519
    iget-object v2, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v14}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 520
    iget-object v2, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v14}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 521
    iget-object v2, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    const/16 v3, 0xff

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setAlpha(I)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    return-void

    :catchall_0
    :cond_0
    move-object/from16 v1, p1

    .line 525
    :catchall_1
    invoke-direct {v0, v12}, Lru/stalker/soc/ArenaHud;->color(I)I

    move-result v2

    .line 526
    iget-object v3, v0, Lru/stalker/soc/ArenaHud;->path:Landroid/graphics/Path;

    invoke-virtual {v3}, Landroid/graphics/Path;->reset()V

    const v3, 0x3ecccccd    # 0.4f

    mul-float v3, v3, p5

    const v4, 0x3ef5c28f    # 0.48f

    mul-float v4, v4, p5

    .line 528
    iget-object v5, v0, Lru/stalker/soc/ArenaHud;->path:Landroid/graphics/Path;

    sub-float v6, v13, v3

    sub-float v7, p4, v4

    invoke-virtual {v5, v6, v7}, Landroid/graphics/Path;->moveTo(FF)V

    .line 529
    iget-object v5, v0, Lru/stalker/soc/ArenaHud;->path:Landroid/graphics/Path;

    add-float v8, v13, v3

    invoke-virtual {v5, v8, v7}, Landroid/graphics/Path;->lineTo(FF)V

    .line 530
    iget-object v5, v0, Lru/stalker/soc/ArenaHud;->path:Landroid/graphics/Path;

    const v9, 0x3e4ccccd    # 0.2f

    mul-float/2addr v9, v4

    add-float v9, p4, v9

    invoke-virtual {v5, v8, v9}, Landroid/graphics/Path;->lineTo(FF)V

    .line 531
    iget-object v5, v0, Lru/stalker/soc/ArenaHud;->path:Landroid/graphics/Path;

    const v8, 0x3f4ccccd    # 0.8f

    mul-float/2addr v3, v8

    add-float v8, v13, v3

    const/high16 v10, 0x3f400000    # 0.75f

    mul-float/2addr v10, v4

    add-float v10, p4, v10

    add-float v4, p4, v4

    invoke-virtual {v5, v8, v10, v13, v4}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 532
    iget-object v5, v0, Lru/stalker/soc/ArenaHud;->path:Landroid/graphics/Path;

    sub-float v3, v13, v3

    invoke-virtual {v5, v3, v10, v6, v9}, Landroid/graphics/Path;->quadTo(FFFF)V

    .line 533
    iget-object v3, v0, Lru/stalker/soc/ArenaHud;->path:Landroid/graphics/Path;

    invoke-virtual {v3}, Landroid/graphics/Path;->close()V

    .line 534
    iget-object v3, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    new-instance v15, Landroid/graphics/LinearGradient;

    const v5, 0x3f733333    # 0.95f

    invoke-static {v2, v5}, Lru/stalker/soc/ArenaHud;->alpha(IF)I

    move-result v20

    invoke-static {v2}, Lru/stalker/soc/ArenaHud;->darker(I)I

    move-result v2

    invoke-static {v2, v5}, Lru/stalker/soc/ArenaHud;->alpha(IF)I

    move-result v21

    sget-object v22, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v16, 0x0

    const/16 v18, 0x0

    move/from16 v19, v4

    move/from16 v17, v7

    invoke-direct/range {v15 .. v22}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v3, v15}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 535
    iget-object v2, v0, Lru/stalker/soc/ArenaHud;->path:Landroid/graphics/Path;

    iget-object v3, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 536
    iget-object v2, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v14}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 537
    iget-object v2, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 538
    iget-object v2, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    const v3, 0x3f99999a    # 1.2f

    invoke-direct {v0, v3}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 539
    iget-object v2, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    const v3, -0x33000001    # -1.3421772E8f

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 540
    iget-object v2, v0, Lru/stalker/soc/ArenaHud;->path:Landroid/graphics/Path;

    iget-object v3, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 541
    iget-object v2, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/4 v2, 0x1

    if-ne v12, v2, :cond_1

    .line 542
    const-string v2, "I"

    goto :goto_0

    :cond_1
    const-string v2, "II"

    :goto_0
    const/high16 v3, 0x40800000    # 4.0f

    invoke-direct {v0, v3}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v3

    add-float v4, p4, v3

    sget-object v7, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    const/4 v8, 0x1

    const/high16 v5, 0x41300000    # 11.0f

    const/4 v6, -0x1

    move v3, v13

    invoke-direct/range {v0 .. v8}, Lru/stalker/soc/ArenaHud;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;Z)V

    return-void
.end method

.method private checkEnd()V
    .locals 8

    .line 238
    iget-boolean v1, p0, Lru/stalker/soc/ArenaHud;->ended:Z

    if-nez v1, :cond_9

    iget-boolean v1, p0, Lru/stalker/soc/ArenaHud;->tdm:Z

    if-eqz v1, :cond_9

    iget v1, p0, Lru/stalker/soc/ArenaHud;->myTeam:I

    const/4 v2, 0x1

    if-ge v1, v2, :cond_0

    goto/16 :goto_3

    .line 239
    :cond_0
    iget v1, p0, Lru/stalker/soc/ArenaHud;->round:I

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    iget-wide v5, p0, Lru/stalker/soc/ArenaHud;->roundAt:J

    sub-long/2addr v3, v5

    const-wide/16 v5, 0x3e8

    div-long/2addr v3, v5

    long-to-int v3, v3

    add-int/2addr v1, v3

    .line 240
    iget v3, p0, Lru/stalker/soc/ArenaHud;->limit:I

    const/4 v4, 0x0

    if-lez v3, :cond_2

    iget v5, p0, Lru/stalker/soc/ArenaHud;->s1:I

    if-ge v5, v3, :cond_1

    iget v5, p0, Lru/stalker/soc/ArenaHud;->s2:I

    if-lt v5, v3, :cond_2

    :cond_1
    move v3, v2

    goto :goto_0

    :cond_2
    move v3, v4

    .line 241
    :goto_0
    iget v5, p0, Lru/stalker/soc/ArenaHud;->timeLimit:I

    if-lez v5, :cond_3

    mul-int/lit8 v5, v5, 0x3c

    if-lt v1, v5, :cond_3

    iget v1, p0, Lru/stalker/soc/ArenaHud;->round:I

    if-lez v1, :cond_3

    move v4, v2

    :cond_3
    if-nez v3, :cond_4

    if-nez v4, :cond_4

    goto/16 :goto_3

    .line 243
    :cond_4
    iput-boolean v2, p0, Lru/stalker/soc/ArenaHud;->ended:Z

    .line 244
    iget v1, p0, Lru/stalker/soc/ArenaHud;->myTeam:I

    if-ne v1, v2, :cond_5

    iget v3, p0, Lru/stalker/soc/ArenaHud;->s1:I

    goto :goto_1

    :cond_5
    iget v3, p0, Lru/stalker/soc/ArenaHud;->s2:I

    :goto_1
    if-ne v1, v2, :cond_6

    iget v2, p0, Lru/stalker/soc/ArenaHud;->s2:I

    goto :goto_2

    :cond_6
    iget v2, p0, Lru/stalker/soc/ArenaHud;->s1:I

    .line 245
    :goto_2
    const-string v4, " \u00b7 "

    const-string v5, " : "

    if-le v3, v2, :cond_7

    invoke-direct {p0, v1}, Lru/stalker/soc/ArenaHud;->team(I)Ljava/lang/String;

    move-result-object v1

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-wide/16 v5, 0x1450

    const/4 v7, 0x1

    const-string v1, "victory"

    const-string v2, "\u041f\u041e\u0411\u0415\u0414\u0410"

    const v4, -0x163b96

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lru/stalker/soc/ArenaHud;->ann(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IJZ)V

    return-void

    :cond_7
    if-ge v3, v2, :cond_8

    rsub-int/lit8 v1, v1, 0x3

    .line 246
    invoke-direct {p0, v1}, Lru/stalker/soc/ArenaHud;->team(I)Ljava/lang/String;

    move-result-object v1

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-wide/16 v5, 0x1450

    const/4 v7, 0x1

    const-string v1, "defeat"

    const-string v2, "\u041f\u041e\u0420\u0410\u0416\u0415\u041d\u0418\u0415"

    const v4, -0x473d34

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lru/stalker/soc/ArenaHud;->ann(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IJZ)V

    return-void

    .line 247
    :cond_8
    iget-object v1, p0, Lru/stalker/soc/ArenaHud;->variant:Ljava/lang/String;

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "variant_"

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-wide/16 v5, 0x1068

    const/4 v7, 0x1

    const-string v2, "\u041d\u0418\u0427\u042c\u042f"

    const v4, -0x12192a

    move-object v0, p0

    invoke-direct/range {v0 .. v7}, Lru/stalker/soc/ArenaHud;->ann(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IJZ)V

    :cond_9
    :goto_3
    return-void
.end method

.method private color(I)I
    .locals 1

    if-ltz p1, :cond_0

    const/4 v0, 0x2

    if-gt p1, v0, :cond_0

    .line 252
    iget-object v0, p0, Lru/stalker/soc/ArenaHud;->teamColor:[I

    aget p1, v0, p1

    return p1

    :cond_0
    iget-object p1, p0, Lru/stalker/soc/ArenaHud;->teamColor:[I

    const/4 v0, 0x0

    aget p1, p1, v0

    return p1
.end method

.method private d(F)F
    .locals 1

    .line 386
    iget v0, p0, Lru/stalker/soc/ArenaHud;->dp:F

    mul-float/2addr p1, v0

    return p1
.end method

.method private static darker(I)I
    .locals 3

    .line 474
    invoke-static {p0}, Landroid/graphics/Color;->alpha(I)I

    move-result v0

    invoke-static {p0}, Landroid/graphics/Color;->red(I)I

    move-result v1

    div-int/lit8 v1, v1, 0x2

    invoke-static {p0}, Landroid/graphics/Color;->green(I)I

    move-result v2

    div-int/lit8 v2, v2, 0x2

    invoke-static {p0}, Landroid/graphics/Color;->blue(I)I

    move-result p0

    div-int/lit8 p0, p0, 0x2

    invoke-static {v0, v1, v2, p0}, Landroid/graphics/Color;->argb(IIII)I

    move-result p0

    return p0
.end method

.method private drawAnns(Landroid/graphics/Canvas;IIFJ)V
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-wide/from16 v2, p5

    .line 857
    iget-object v4, v0, Lru/stalker/soc/ArenaHud;->anns:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_0

    goto/16 :goto_6

    .line 858
    :cond_0
    iget-object v4, v0, Lru/stalker/soc/ArenaHud;->anns:Ljava/util/List;

    const/4 v10, 0x0

    invoke-interface {v4, v10}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v4

    move-object v11, v4

    check-cast v11, Lru/stalker/soc/ArenaHud$Ann;

    .line 859
    iget-wide v4, v11, Lru/stalker/soc/ArenaHud$Ann;->at:J

    const-wide/16 v6, 0x0

    cmp-long v4, v4, v6

    if-nez v4, :cond_1

    iput-wide v2, v11, Lru/stalker/soc/ArenaHud$Ann;->at:J

    .line 860
    :cond_1
    iget-wide v4, v11, Lru/stalker/soc/ArenaHud$Ann;->at:J

    sub-long/2addr v2, v4

    .line 861
    iget-wide v4, v11, Lru/stalker/soc/ArenaHud$Ann;->dur:J

    cmp-long v4, v2, v4

    if-lez v4, :cond_2

    .line 862
    iget-object v1, v0, Lru/stalker/soc/ArenaHud;->anns:Ljava/util/List;

    invoke-interface {v1, v10}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    return-void

    :cond_2
    long-to-float v4, v2

    const/high16 v5, 0x435c0000    # 220.0f

    div-float/2addr v4, v5

    const/high16 v5, 0x3f800000    # 1.0f

    .line 865
    invoke-static {v5, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    iget-wide v6, v11, Lru/stalker/soc/ArenaHud$Ann;->dur:J

    const-wide/16 v8, 0x140

    sub-long/2addr v6, v8

    cmp-long v6, v2, v6

    if-lez v6, :cond_3

    iget-wide v6, v11, Lru/stalker/soc/ArenaHud$Ann;->dur:J

    sub-long/2addr v6, v2

    long-to-float v2, v6

    const/high16 v3, 0x43a00000    # 320.0f

    div-float/2addr v2, v3

    goto :goto_0

    :cond_3
    move v2, v5

    .line 866
    :goto_0
    invoke-static {v4, v2}, Ljava/lang/Math;->min(FF)F

    move-result v12

    sub-float v2, v5, v4

    mul-float/2addr v2, v2

    sub-float v2, v5, v2

    .line 867
    iget-boolean v3, v11, Lru/stalker/soc/ArenaHud$Ann;->major:Z

    if-eqz v3, :cond_4

    const/high16 v3, 0x42b80000    # 92.0f

    goto :goto_1

    :cond_4
    const/high16 v3, 0x42680000    # 58.0f

    :goto_1
    invoke-direct {v0, v3}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v3

    const/high16 v4, 0x42380000    # 46.0f

    invoke-direct {v0, v4}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v6

    add-float/2addr v6, v3

    move/from16 v7, p2

    int-to-float v7, v7

    const/high16 v8, 0x40000000    # 2.0f

    div-float v14, v7, v8

    const/high16 v9, 0x41000000    # 8.0f

    .line 868
    invoke-direct {v0, v9}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v9

    add-float v9, p4, v9

    move/from16 v13, p3

    int-to-float v13, v13

    const/high16 v15, 0x3f000000    # 0.5f

    mul-float/2addr v13, v15

    move/from16 p2, v8

    const/high16 v8, 0x42080000    # 34.0f

    .line 871
    invoke-direct {v0, v8}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v8

    sub-float/2addr v13, v8

    move v8, v9

    :goto_2
    add-float v10, v8, v6

    cmpg-float v16, v10, v13

    if-gtz v16, :cond_6

    .line 873
    iget-object v5, v0, Lru/stalker/soc/ArenaHud;->rf:Landroid/graphics/RectF;

    const/high16 v15, 0x43160000    # 150.0f

    invoke-direct {v0, v15}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v16

    sub-float v4, v14, v16

    invoke-direct {v0, v15}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v15

    add-float/2addr v15, v14

    invoke-virtual {v5, v4, v8, v15, v10}, Landroid/graphics/RectF;->set(FFFF)V

    .line 874
    iget-object v4, v0, Lru/stalker/soc/ArenaHud;->rf:Landroid/graphics/RectF;

    invoke-direct {v0, v4}, Lru/stalker/soc/ArenaHud;->free(Landroid/graphics/RectF;)Z

    move-result v4

    if-eqz v4, :cond_5

    move v9, v8

    goto :goto_3

    :cond_5
    const/high16 v4, 0x41200000    # 10.0f

    .line 872
    invoke-direct {v0, v4}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v4

    add-float/2addr v8, v4

    const/high16 v4, 0x42380000    # 46.0f

    const/high16 v5, 0x3f800000    # 1.0f

    const/high16 v15, 0x3f000000    # 0.5f

    goto :goto_2

    :cond_6
    :goto_3
    add-float/2addr v6, v9

    cmpl-float v4, v6, v13

    if-lez v4, :cond_7

    sub-float v4, v13, v9

    const/high16 v5, 0x42380000    # 46.0f

    .line 877
    invoke-direct {v0, v5}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v6

    sub-float/2addr v4, v6

    div-float/2addr v4, v3

    const/high16 v6, 0x3f000000    # 0.5f

    invoke-static {v6, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    const/high16 v6, 0x3f800000    # 1.0f

    .line 878
    invoke-static {v6, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    mul-float/2addr v3, v4

    .line 879
    invoke-direct {v0, v5}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v4

    add-float/2addr v4, v3

    add-float v5, v9, v4

    cmpl-float v5, v5, v13

    if-lez v5, :cond_7

    const/high16 v5, 0x40800000    # 4.0f

    .line 880
    invoke-direct {v0, v5}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v5

    sub-float/2addr v13, v4

    invoke-static {v5, v13}, Ljava/lang/Math;->max(FF)F

    move-result v9

    :cond_7
    div-float v4, v3, p2

    add-float v15, v9, v4

    .line 883
    iget-object v4, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    new-instance v13, Landroid/graphics/RadialGradient;

    const v5, 0x3f666666    # 0.9f

    mul-float v16, v3, v5

    iget v5, v11, Lru/stalker/soc/ArenaHud$Ann;->color:I

    const v6, 0x3ee66666    # 0.45f

    mul-float/2addr v6, v12

    invoke-static {v5, v6}, Lru/stalker/soc/ArenaHud;->alpha(IF)I

    move-result v17

    const/16 v18, 0x0

    sget-object v19, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v13 .. v19}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    move/from16 v5, v16

    invoke-virtual {v4, v13}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 884
    iget-object v4, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v14, v15, v5, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 885
    iget-object v4, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 886
    iget-object v4, v11, Lru/stalker/soc/ArenaHud$Ann;->badge:Ljava/lang/String;

    invoke-direct {v0, v4}, Lru/stalker/soc/ArenaHud;->badge(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v4

    if-eqz v4, :cond_8

    const v6, 0x3eb33333    # 0.35f

    mul-float/2addr v2, v6

    const v6, 0x3faccccd    # 1.35f

    sub-float/2addr v6, v2

    mul-float/2addr v6, v3

    div-float v6, v6, p2

    .line 889
    iget-object v2, v0, Lru/stalker/soc/ArenaHud;->tmp:Landroid/graphics/RectF;

    sub-float v8, v14, v6

    sub-float v10, v15, v6

    add-float v13, v14, v6

    add-float/2addr v15, v6

    invoke-virtual {v2, v8, v10, v13, v15}, Landroid/graphics/RectF;->set(FFFF)V

    .line 890
    iget-object v2, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    const/high16 v6, 0x437f0000    # 255.0f

    mul-float/2addr v6, v12

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 891
    iget-object v2, v0, Lru/stalker/soc/ArenaHud;->tmp:Landroid/graphics/RectF;

    iget-object v6, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v5, v2, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 892
    iget-object v2, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    const/16 v4, 0xff

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    :cond_8
    add-float/2addr v9, v3

    const/high16 v2, 0x41900000    # 18.0f

    .line 894
    invoke-direct {v0, v2}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v2

    add-float v4, v9, v2

    .line 895
    iget-object v2, v11, Lru/stalker/soc/ArenaHud$Ann;->big:Ljava/lang/String;

    iget-boolean v3, v11, Lru/stalker/soc/ArenaHud$Ann;->major:Z

    const/high16 v5, 0x41c00000    # 24.0f

    const/high16 v10, 0x41880000    # 17.0f

    if-eqz v3, :cond_9

    move v3, v5

    goto :goto_4

    :cond_9
    move v3, v10

    :goto_4
    const v6, 0x3f333333    # 0.7f

    mul-float v13, v7, v6

    const/4 v6, 0x1

    invoke-direct {v0, v2, v3, v13, v6}, Lru/stalker/soc/ArenaHud;->fit(Ljava/lang/String;FFZ)Ljava/lang/String;

    move-result-object v2

    iget-boolean v3, v11, Lru/stalker/soc/ArenaHud$Ann;->major:Z

    if-eqz v3, :cond_a

    goto :goto_5

    :cond_a
    move v5, v10

    :goto_5
    iget v3, v11, Lru/stalker/soc/ArenaHud$Ann;->color:I

    invoke-static {v3, v12}, Lru/stalker/soc/ArenaHud;->alpha(IF)I

    move-result v6

    sget-object v7, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    const/4 v8, 0x1

    const v9, 0x3da3d70a    # 0.08f

    move v3, v14

    invoke-direct/range {v0 .. v9}, Lru/stalker/soc/ArenaHud;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;ZF)V

    .line 896
    iget-object v1, v11, Lru/stalker/soc/ArenaHud$Ann;->small:Ljava/lang/String;

    if-eqz v1, :cond_b

    iget-object v1, v11, Lru/stalker/soc/ArenaHud$Ann;->small:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_b

    .line 897
    iget-object v1, v11, Lru/stalker/soc/ArenaHud$Ann;->small:Ljava/lang/String;

    const/high16 v2, 0x41400000    # 12.0f

    const/4 v3, 0x0

    invoke-direct {v0, v1, v2, v13, v3}, Lru/stalker/soc/ArenaHud;->fit(Ljava/lang/String;FFZ)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v10}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v1

    add-float/2addr v4, v1

    const v1, -0x12192a

    invoke-static {v1, v12}, Lru/stalker/soc/ArenaHud;->alpha(IF)I

    move-result v6

    sget-object v7, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    const/4 v8, 0x0

    const/high16 v5, 0x41400000    # 12.0f

    move-object/from16 v1, p1

    move v3, v14

    invoke-direct/range {v0 .. v8}, Lru/stalker/soc/ArenaHud;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;Z)V

    :cond_b
    :goto_6
    return-void
.end method

.method private drawBlowout(Landroid/graphics/Canvas;FJ)F
    .locals 20

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 730
    iget v2, v0, Lru/stalker/soc/ArenaHud;->phase:I

    if-nez v2, :cond_0

    return p2

    :cond_0
    const/high16 v2, 0x43c80000    # 400.0f

    .line 731
    invoke-direct {v0, v2}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v2

    iget-object v3, v0, Lru/stalker/soc/ArenaHud;->board:Landroid/graphics/RectF;

    invoke-virtual {v3}, Landroid/graphics/RectF;->width()F

    move-result v3

    const v4, 0x3f6b851f    # 0.92f

    mul-float/2addr v3, v4

    const/high16 v4, 0x43960000    # 300.0f

    invoke-direct {v0, v4}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v2

    const/high16 v3, 0x41f00000    # 30.0f

    invoke-direct {v0, v3}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v3

    .line 732
    iget-object v4, v0, Lru/stalker/soc/ArenaHud;->rf:Landroid/graphics/RectF;

    iget-object v5, v0, Lru/stalker/soc/ArenaHud;->board:Landroid/graphics/RectF;

    invoke-virtual {v5}, Landroid/graphics/RectF;->centerX()F

    move-result v5

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v2, v6

    sub-float/2addr v5, v2

    const/high16 v10, 0x40800000    # 4.0f

    invoke-direct {v0, v10}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v6

    add-float v6, p2, v6

    iget-object v7, v0, Lru/stalker/soc/ArenaHud;->board:Landroid/graphics/RectF;

    invoke-virtual {v7}, Landroid/graphics/RectF;->centerX()F

    move-result v7

    add-float/2addr v7, v2

    invoke-direct {v0, v10}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v2

    add-float v2, p2, v2

    add-float/2addr v2, v3

    invoke-virtual {v4, v5, v6, v7, v2}, Landroid/graphics/RectF;->set(FFFF)V

    move-wide/from16 v4, p3

    long-to-double v4, v4

    const-wide v6, 0x4070400000000000L    # 260.0

    div-double/2addr v4, v6

    .line 733
    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Math;->abs(D)D

    move-result-wide v4

    double-to-float v2, v4

    const v4, 0x3ee66666    # 0.45f

    mul-float/2addr v2, v4

    const v4, 0x3f0ccccd    # 0.55f

    add-float v11, v2, v4

    .line 734
    iget-object v2, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    new-instance v12, Landroid/graphics/LinearGradient;

    iget-object v4, v0, Lru/stalker/soc/ArenaHud;->rf:Landroid/graphics/RectF;

    iget v13, v4, Landroid/graphics/RectF;->left:F

    iget-object v4, v0, Lru/stalker/soc/ArenaHud;->rf:Landroid/graphics/RectF;

    iget v15, v4, Landroid/graphics/RectF;->right:F

    const v4, -0xfdbf9fb

    const v5, -0xfbdf4fa

    filled-new-array {v5, v4, v5}, [I

    move-result-object v17

    const/16 v18, 0x0

    sget-object v19, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v14, 0x0

    const/16 v16, 0x0

    invoke-direct/range {v12 .. v19}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v2, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 735
    iget-object v2, v0, Lru/stalker/soc/ArenaHud;->rf:Landroid/graphics/RectF;

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-direct {v0, v4}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v5

    invoke-direct {v0, v4}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v6

    iget-object v7, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v5, v6, v7}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 736
    iget-object v2, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 737
    iget-object v2, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 738
    iget-object v2, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    const v6, 0x3fa66666    # 1.3f

    invoke-direct {v0, v6}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v6

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 739
    iget-object v2, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    const v12, -0xb4c2

    invoke-static {v12, v11}, Lru/stalker/soc/ArenaHud;->alpha(IF)I

    move-result v6

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 740
    iget-object v2, v0, Lru/stalker/soc/ArenaHud;->rf:Landroid/graphics/RectF;

    invoke-direct {v0, v4}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v6

    invoke-direct {v0, v4}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v4

    iget-object v7, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v6, v4, v7}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 741
    iget-object v2, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 742
    iget v2, v0, Lru/stalker/soc/ArenaHud;->phase:I

    const/4 v4, 0x1

    if-ne v2, v4, :cond_1

    const-string v2, "blowout_warn"

    goto :goto_0

    :cond_1
    const-string v2, "blowout_wave"

    :goto_0
    invoke-direct {v0, v2}, Lru/stalker/soc/ArenaHud;->badge(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    .line 743
    iget-object v6, v0, Lru/stalker/soc/ArenaHud;->rf:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->left:F

    invoke-direct {v0, v10}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v7

    add-float/2addr v6, v7

    if-eqz v2, :cond_2

    .line 745
    iget-object v7, v0, Lru/stalker/soc/ArenaHud;->tmp:Landroid/graphics/RectF;

    iget-object v8, v0, Lru/stalker/soc/ArenaHud;->rf:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->top:F

    const/high16 v9, 0x40a00000    # 5.0f

    invoke-direct {v0, v9}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v13

    sub-float/2addr v8, v13

    add-float/2addr v3, v6

    const/high16 v13, 0x41200000    # 10.0f

    invoke-direct {v0, v13}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v13

    add-float/2addr v3, v13

    iget-object v13, v0, Lru/stalker/soc/ArenaHud;->rf:Landroid/graphics/RectF;

    iget v13, v13, Landroid/graphics/RectF;->bottom:F

    invoke-direct {v0, v9}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v9

    add-float/2addr v13, v9

    invoke-virtual {v7, v6, v8, v3, v13}, Landroid/graphics/RectF;->set(FFFF)V

    .line 746
    iget-object v3, v0, Lru/stalker/soc/ArenaHud;->tmp:Landroid/graphics/RectF;

    iget-object v6, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v5, v3, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 747
    iget-object v2, v0, Lru/stalker/soc/ArenaHud;->tmp:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->right:F

    invoke-direct {v0, v10}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v3

    add-float/2addr v2, v3

    goto :goto_1

    :cond_2
    const/high16 v2, 0x41000000    # 8.0f

    .line 748
    invoke-direct {v0, v2}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v2

    add-float/2addr v2, v6

    :goto_1
    move v3, v2

    .line 749
    iget v2, v0, Lru/stalker/soc/ArenaHud;->phase:I

    const-string v5, " \u0421"

    if-ne v2, v4, :cond_3

    iget v2, v0, Lru/stalker/soc/ArenaHud;->left:I

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "\u0412\u042b\u0411\u0420\u041e\u0421 \u0427\u0415\u0420\u0415\u0417 "

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    goto :goto_2

    :cond_3
    iget v2, v0, Lru/stalker/soc/ArenaHud;->left:I

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v6, "\u0412\u041e\u041b\u041d\u0410 \u00b7 "

    invoke-direct {v4, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    :goto_2
    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 750
    iget-object v4, v0, Lru/stalker/soc/ArenaHud;->rf:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->top:F

    const/high16 v13, 0x41a00000    # 20.0f

    invoke-direct {v0, v13}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v5

    add-float/2addr v4, v5

    sget-object v7, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/4 v8, 0x1

    const v9, 0x3d75c28f    # 0.06f

    const/high16 v5, 0x41580000    # 13.5f

    const/4 v6, -0x1

    invoke-direct/range {v0 .. v9}, Lru/stalker/soc/ArenaHud;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;ZF)V

    .line 751
    iget-boolean v1, v0, Lru/stalker/soc/ArenaHud;->alive:Z

    if-eqz v1, :cond_6

    iget-boolean v1, v0, Lru/stalker/soc/ArenaHud;->safe:Z

    if-eqz v1, :cond_4

    const-string v1, "\u0412\u042b \u0412 \u0423\u041a\u0420\u042b\u0422\u0418\u0418"

    goto :goto_3

    :cond_4
    const-string v1, "\u041d\u0415 \u0412 \u0423\u041a\u0420\u042b\u0422\u0418\u0418"

    :goto_3
    move-object v2, v1

    iget-object v1, v0, Lru/stalker/soc/ArenaHud;->rf:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->right:F

    const/high16 v3, 0x41400000    # 12.0f

    invoke-direct {v0, v3}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v3

    sub-float v3, v1, v3

    iget-object v1, v0, Lru/stalker/soc/ArenaHud;->rf:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->top:F

    invoke-direct {v0, v13}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v4

    add-float/2addr v4, v1

    .line 752
    iget-boolean v1, v0, Lru/stalker/soc/ArenaHud;->safe:Z

    if-eqz v1, :cond_5

    const v1, -0x830f84

    goto :goto_4

    :cond_5
    invoke-static {v12, v11}, Lru/stalker/soc/ArenaHud;->alpha(IF)I

    move-result v1

    :goto_4
    move v6, v1

    sget-object v7, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    const/4 v8, 0x1

    const v9, 0x3da3d70a    # 0.08f

    const/high16 v5, 0x41380000    # 11.5f

    move-object/from16 v1, p1

    .line 751
    invoke-direct/range {v0 .. v9}, Lru/stalker/soc/ArenaHud;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;ZF)V

    .line 753
    :cond_6
    iget-object v1, v0, Lru/stalker/soc/ArenaHud;->rf:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    invoke-direct {v0, v10}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v2

    add-float/2addr v1, v2

    return v1
.end method

.method private drawBoard(Landroid/graphics/Canvas;J)V
    .locals 33

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 547
    iget-object v10, v0, Lru/stalker/soc/ArenaHud;->board:Landroid/graphics/RectF;

    const/high16 v2, 0x42900000    # 72.0f

    .line 548
    invoke-direct {v0, v2}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v11

    invoke-virtual {v10}, Landroid/graphics/RectF;->width()F

    move-result v2

    sub-float/2addr v2, v11

    const/high16 v12, 0x40000000    # 2.0f

    div-float v13, v2, v12

    invoke-virtual {v10}, Landroid/graphics/RectF;->height()F

    move-result v14

    .line 549
    iget v2, v0, Lru/stalker/soc/ArenaHud;->round:I

    iget-wide v3, v0, Lru/stalker/soc/ArenaHud;->roundAt:J

    sub-long v3, p2, v3

    const-wide/16 v5, 0x3e8

    div-long/2addr v3, v5

    long-to-int v3, v3

    add-int/2addr v2, v3

    .line 550
    iget v3, v0, Lru/stalker/soc/ArenaHud;->timeLimit:I

    const/4 v15, 0x0

    const/16 v7, 0x3c

    if-lez v3, :cond_0

    mul-int/2addr v3, v7

    sub-int/2addr v3, v2

    invoke-static {v15, v3}, Ljava/lang/Math;->max(II)I

    move-result v2

    :cond_0
    move v8, v2

    const/4 v9, 0x1

    move v2, v9

    :goto_0
    const/4 v3, 0x2

    if-gt v2, v3, :cond_15

    if-ne v2, v9, :cond_1

    move/from16 v17, v9

    goto :goto_1

    :cond_1
    const/16 v17, 0x0

    :goto_1
    if-eqz v17, :cond_2

    .line 553
    iget v3, v10, Landroid/graphics/RectF;->left:F

    goto :goto_2

    :cond_2
    iget v3, v10, Landroid/graphics/RectF;->right:F

    sub-float/2addr v3, v13

    :goto_2
    add-float v15, v3, v13

    .line 554
    invoke-direct {v0, v2}, Lru/stalker/soc/ArenaHud;->color(I)I

    move-result v12

    if-ne v2, v9, :cond_3

    iget v6, v0, Lru/stalker/soc/ArenaHud;->s1:I

    goto :goto_3

    :cond_3
    iget v6, v0, Lru/stalker/soc/ArenaHud;->s2:I

    :goto_3
    const/high16 v9, 0x41400000    # 12.0f

    .line 555
    invoke-direct {v0, v9}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v9

    .line 556
    iget-object v7, v0, Lru/stalker/soc/ArenaHud;->path:Landroid/graphics/Path;

    invoke-virtual {v7}, Landroid/graphics/Path;->reset()V

    if-eqz v17, :cond_4

    .line 557
    iget-object v7, v0, Lru/stalker/soc/ArenaHud;->path:Landroid/graphics/Path;

    add-float v5, v3, v9

    iget v4, v10, Landroid/graphics/RectF;->top:F

    invoke-virtual {v7, v5, v4}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object v4, v0, Lru/stalker/soc/ArenaHud;->path:Landroid/graphics/Path;

    iget v5, v10, Landroid/graphics/RectF;->top:F

    invoke-virtual {v4, v15, v5}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v4, v0, Lru/stalker/soc/ArenaHud;->path:Landroid/graphics/Path;

    iget v5, v10, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {v4, v15, v5}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v4, v0, Lru/stalker/soc/ArenaHud;->path:Landroid/graphics/Path;

    iget v5, v10, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {v4, v3, v5}, Landroid/graphics/Path;->lineTo(FF)V

    goto :goto_4

    .line 558
    :cond_4
    iget-object v4, v0, Lru/stalker/soc/ArenaHud;->path:Landroid/graphics/Path;

    iget v5, v10, Landroid/graphics/RectF;->top:F

    invoke-virtual {v4, v3, v5}, Landroid/graphics/Path;->moveTo(FF)V

    iget-object v4, v0, Lru/stalker/soc/ArenaHud;->path:Landroid/graphics/Path;

    sub-float v5, v15, v9

    iget v7, v10, Landroid/graphics/RectF;->top:F

    invoke-virtual {v4, v5, v7}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v4, v0, Lru/stalker/soc/ArenaHud;->path:Landroid/graphics/Path;

    iget v5, v10, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {v4, v15, v5}, Landroid/graphics/Path;->lineTo(FF)V

    iget-object v4, v0, Lru/stalker/soc/ArenaHud;->path:Landroid/graphics/Path;

    iget v5, v10, Landroid/graphics/RectF;->bottom:F

    invoke-virtual {v4, v3, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 559
    :goto_4
    iget-object v4, v0, Lru/stalker/soc/ArenaHud;->path:Landroid/graphics/Path;

    invoke-virtual {v4}, Landroid/graphics/Path;->close()V

    .line 560
    iget-object v4, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    new-instance v23, Landroid/graphics/LinearGradient;

    if-eqz v17, :cond_5

    move/from16 v24, v3

    goto :goto_5

    :cond_5
    move/from16 v24, v15

    :goto_5
    if-eqz v17, :cond_6

    move/from16 v26, v15

    goto :goto_6

    :cond_6
    move/from16 v26, v3

    :goto_6
    const v5, 0x3eb851ec    # 0.36f

    invoke-static {v12, v5}, Lru/stalker/soc/ArenaHud;->alpha(IF)I

    move-result v5

    const v7, -0xdebe8e7

    move/from16 v31, v3

    const v3, -0xdf2f0ef

    filled-new-array {v5, v7, v3}, [I

    move-result-object v28

    const/4 v3, 0x3

    new-array v3, v3, [F

    fill-array-data v3, :array_0

    sget-object v30, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v25, 0x0

    const/16 v27, 0x0

    move-object/from16 v29, v3

    invoke-direct/range {v23 .. v30}, Landroid/graphics/LinearGradient;-><init>(FFFF[I[FLandroid/graphics/Shader$TileMode;)V

    move-object/from16 v3, v23

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 562
    iget-object v3, v0, Lru/stalker/soc/ArenaHud;->path:Landroid/graphics/Path;

    iget-object v4, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 563
    iget-object v3, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 564
    iget-object v3, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 565
    iget-object v3, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    iget v4, v0, Lru/stalker/soc/ArenaHud;->myTeam:I

    const/high16 v7, 0x3f800000    # 1.0f

    if-ne v2, v4, :cond_7

    const v4, 0x3fcccccd    # 1.6f

    goto :goto_7

    :cond_7
    move v4, v7

    :goto_7
    invoke-direct {v0, v4}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 566
    iget-object v3, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    iget v4, v0, Lru/stalker/soc/ArenaHud;->myTeam:I

    if-ne v2, v4, :cond_8

    const v4, 0x3f666666    # 0.9f

    const v5, -0x163b96

    invoke-static {v5, v4}, Lru/stalker/soc/ArenaHud;->alpha(IF)I

    move-result v4

    goto :goto_8

    :cond_8
    const v5, -0x163b96

    const/high16 v4, 0x3f000000    # 0.5f

    invoke-static {v12, v4}, Lru/stalker/soc/ArenaHud;->alpha(IF)I

    move-result v4

    :goto_8
    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 567
    iget-object v3, v0, Lru/stalker/soc/ArenaHud;->path:Landroid/graphics/Path;

    iget-object v4, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 568
    iget-object v3, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v3, 0x41a00000    # 20.0f

    .line 570
    invoke-direct {v0, v3}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v4

    sub-float v4, v13, v4

    iget v3, v0, Lru/stalker/soc/ArenaHud;->limit:I

    const/16 v22, 0x0

    if-lez v3, :cond_9

    int-to-float v5, v6

    int-to-float v3, v3

    div-float/2addr v5, v3

    invoke-static {v7, v5}, Ljava/lang/Math;->min(FF)F

    move-result v3

    goto :goto_9

    :cond_9
    move/from16 v3, v22

    :goto_9
    mul-float v24, v4, v3

    iget v3, v10, Landroid/graphics/RectF;->bottom:F

    const/high16 v5, 0x40800000    # 4.0f

    invoke-direct {v0, v5}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v5

    sub-float v5, v3, v5

    .line 571
    iget-object v3, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    const v7, 0x33ffffff

    invoke-virtual {v3, v7}, Landroid/graphics/Paint;->setColor(I)V

    if-eqz v17, :cond_a

    const/high16 v7, 0x40c00000    # 6.0f

    .line 572
    invoke-direct {v0, v7}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v3

    sub-float v3, v15, v3

    sub-float/2addr v3, v4

    const/high16 v4, 0x40000000    # 2.0f

    invoke-direct {v0, v4}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v18

    sub-float v18, v5, v18

    invoke-direct {v0, v7}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v21

    sub-float v21, v15, v21

    move/from16 v26, v6

    iget-object v6, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    move/from16 v19, v2

    move v2, v3

    move/from16 v3, v18

    move/from16 v4, v21

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto :goto_a

    :cond_a
    move/from16 v19, v2

    move/from16 v26, v6

    const/high16 v7, 0x40c00000    # 6.0f

    .line 573
    invoke-direct {v0, v7}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v1

    add-float v2, v31, v1

    const/high16 v1, 0x40000000    # 2.0f

    invoke-direct {v0, v1}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v3

    sub-float v3, v5, v3

    invoke-direct {v0, v7}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v1

    add-float v1, v31, v1

    add-float/2addr v4, v1

    iget-object v6, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 574
    :goto_a
    iget-object v1, v0, Lru/stalker/soc/ArenaHud;->glow:Landroid/graphics/Paint;

    invoke-virtual {v1, v12}, Landroid/graphics/Paint;->setColor(I)V

    .line 575
    iget-object v1, v0, Lru/stalker/soc/ArenaHud;->glow:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/BlurMaskFilter;

    const/high16 v3, 0x40400000    # 3.0f

    invoke-direct {v0, v3}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v3

    sget-object v4, Landroid/graphics/BlurMaskFilter$Blur;->NORMAL:Landroid/graphics/BlurMaskFilter$Blur;

    invoke-direct {v2, v3, v4}, Landroid/graphics/BlurMaskFilter;-><init>(FLandroid/graphics/BlurMaskFilter$Blur;)V

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    const/high16 v7, 0x40c00000    # 6.0f

    .line 576
    invoke-direct {v0, v7}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v1

    if-eqz v17, :cond_b

    sub-float v1, v15, v1

    sub-float v1, v1, v24

    goto :goto_b

    :cond_b
    add-float v1, v31, v1

    :goto_b
    move v2, v1

    invoke-direct {v0, v7}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v1

    if-eqz v17, :cond_c

    sub-float v1, v15, v1

    goto :goto_c

    :cond_c
    add-float v3, v31, v1

    add-float v1, v3, v24

    :goto_c
    move v4, v1

    cmpl-float v1, v24, v22

    const/high16 v7, 0x40000000    # 2.0f

    if-lez v1, :cond_d

    .line 577
    invoke-direct {v0, v7}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v1

    sub-float v3, v5, v1

    iget-object v6, v0, Lru/stalker/soc/ArenaHud;->glow:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    invoke-direct {v0, v7}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v1

    sub-float v3, v5, v1

    invoke-direct {v0, v12}, Lru/stalker/soc/ArenaHud;->paintColor(I)Landroid/graphics/Paint;

    move-result-object v6

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    :cond_d
    const v1, 0x3f4ccccd    # 0.8f

    mul-float v5, v14, v1

    if-eqz v17, :cond_e

    add-float v3, v31, v9

    div-float v1, v5, v7

    add-float/2addr v3, v1

    .line 580
    invoke-direct {v0, v7}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v1

    add-float/2addr v3, v1

    goto :goto_d

    :cond_e
    sub-float v1, v15, v9

    div-float v2, v5, v7

    sub-float/2addr v1, v2

    invoke-direct {v0, v7}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v2

    sub-float v3, v1, v2

    .line 581
    :goto_d
    invoke-virtual {v10}, Landroid/graphics/RectF;->centerY()F

    move-result v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-direct {v0, v2}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v2

    sub-float v4, v1, v2

    move-object/from16 v1, p1

    move/from16 v2, v19

    invoke-direct/range {v0 .. v5}, Lru/stalker/soc/ArenaHud;->banner(Landroid/graphics/Canvas;IFFF)V

    move v1, v2

    const/high16 v2, 0x42580000    # 54.0f

    .line 582
    invoke-direct {v0, v2}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v2

    sub-float v4, v13, v9

    sub-float/2addr v4, v5

    sub-float/2addr v4, v2

    const/high16 v2, 0x41800000    # 16.0f

    invoke-direct {v0, v2}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v2

    sub-float/2addr v4, v2

    .line 583
    invoke-direct {v0, v1}, Lru/stalker/soc/ArenaHud;->team(I)Ljava/lang/String;

    move-result-object v2

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v6}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const/high16 v6, 0x41500000    # 13.0f

    const/4 v7, 0x1

    invoke-direct {v0, v2, v6, v4, v7}, Lru/stalker/soc/ArenaHud;->fit(Ljava/lang/String;FFZ)Ljava/lang/String;

    move-result-object v2

    if-eqz v17, :cond_f

    const/high16 v18, 0x40000000    # 2.0f

    div-float v5, v5, v18

    add-float/2addr v3, v5

    const/high16 v4, 0x40c00000    # 6.0f

    .line 584
    invoke-direct {v0, v4}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v4

    add-float/2addr v3, v4

    goto :goto_e

    :cond_f
    const/high16 v4, 0x40c00000    # 6.0f

    const/high16 v18, 0x40000000    # 2.0f

    div-float v5, v5, v18

    sub-float/2addr v3, v5

    invoke-direct {v0, v4}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v4

    sub-float/2addr v3, v4

    :goto_e
    if-eqz v17, :cond_10

    .line 585
    sget-object v4, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    goto :goto_f

    :cond_10
    sget-object v4, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    .line 586
    :goto_f
    iget v5, v10, Landroid/graphics/RectF;->top:F

    const/high16 v6, 0x41a00000    # 20.0f

    invoke-direct {v0, v6}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v6

    add-float/2addr v5, v6

    move v6, v8

    const/4 v8, 0x1

    const v9, 0x3d23d70a    # 0.04f

    move/from16 v20, v7

    move-object v7, v4

    move v4, v5

    const/high16 v5, 0x41500000    # 13.0f

    move/from16 v16, v12

    move v12, v6

    move/from16 v6, v16

    move/from16 v16, v11

    move/from16 v19, v13

    const/16 v13, 0x3c

    move v11, v1

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v9}, Lru/stalker/soc/ArenaHud;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;ZF)V

    .line 587
    iget v1, v0, Lru/stalker/soc/ArenaHud;->myTeam:I

    if-ne v11, v1, :cond_11

    const-string v1, "\u0412\u0410\u0428 \u041a\u041b\u0410\u041d"

    goto :goto_10

    :cond_11
    const-string v1, "\u041f\u0420\u041e\u0422\u0418\u0412\u041d\u0418\u041a"

    :goto_10
    move-object v2, v1

    iget v1, v10, Landroid/graphics/RectF;->top:F

    const/high16 v4, 0x42080000    # 34.0f

    invoke-direct {v0, v4}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v4

    add-float/2addr v4, v1

    iget v1, v0, Lru/stalker/soc/ArenaHud;->myTeam:I

    if-ne v11, v1, :cond_12

    const v6, -0x163b96

    goto :goto_11

    :cond_12
    const v5, -0x656a76

    move v6, v5

    :goto_11
    const/4 v8, 0x1

    const v9, 0x3e0f5c29    # 0.14f

    const/high16 v5, 0x41080000    # 8.5f

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v9}, Lru/stalker/soc/ArenaHud;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;ZF)V

    .line 588
    invoke-static/range {v26 .. v26}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    const/high16 v1, 0x41200000    # 10.0f

    invoke-direct {v0, v1}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v1

    if-eqz v17, :cond_13

    sub-float/2addr v15, v1

    goto :goto_12

    :cond_13
    add-float v15, v31, v1

    :goto_12
    move v3, v15

    iget v1, v10, Landroid/graphics/RectF;->top:F

    const/high16 v4, 0x41f80000    # 31.0f

    invoke-direct {v0, v4}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v4

    add-float/2addr v4, v1

    if-eqz v17, :cond_14

    sget-object v1, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    goto :goto_13

    :cond_14
    sget-object v1, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    :goto_13
    move-object v7, v1

    const/4 v8, 0x1

    const/high16 v5, 0x41c80000    # 25.0f

    const/4 v6, -0x1

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v8}, Lru/stalker/soc/ArenaHud;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;Z)V

    add-int/lit8 v2, v11, 0x1

    move v8, v12

    move v7, v13

    move/from16 v11, v16

    move/from16 v13, v19

    move/from16 v9, v20

    const/high16 v12, 0x40000000    # 2.0f

    const/4 v15, 0x0

    goto/16 :goto_0

    :cond_15
    move v12, v8

    move/from16 v20, v9

    move/from16 v16, v11

    const/high16 v3, 0x40400000    # 3.0f

    const/16 v13, 0x3c

    .line 591
    invoke-virtual {v10}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    const/high16 v18, 0x40000000    # 2.0f

    div-float v11, v16, v18

    sub-float v4, v2, v11

    invoke-direct {v0, v3}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v5

    add-float/2addr v4, v5

    add-float/2addr v11, v2

    invoke-direct {v0, v3}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v3

    sub-float/2addr v11, v3

    .line 592
    iget-object v3, v0, Lru/stalker/soc/ArenaHud;->path:Landroid/graphics/Path;

    invoke-virtual {v3}, Landroid/graphics/Path;->reset()V

    .line 593
    iget-object v3, v0, Lru/stalker/soc/ArenaHud;->path:Landroid/graphics/Path;

    const/high16 v7, 0x40c00000    # 6.0f

    invoke-direct {v0, v7}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v5

    add-float/2addr v5, v4

    iget v6, v10, Landroid/graphics/RectF;->top:F

    const/high16 v8, 0x40000000    # 2.0f

    invoke-direct {v0, v8}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v9

    sub-float/2addr v6, v9

    invoke-virtual {v3, v5, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 594
    iget-object v3, v0, Lru/stalker/soc/ArenaHud;->path:Landroid/graphics/Path;

    invoke-direct {v0, v7}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v5

    sub-float v5, v11, v5

    iget v6, v10, Landroid/graphics/RectF;->top:F

    invoke-direct {v0, v8}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v7

    sub-float/2addr v6, v7

    invoke-virtual {v3, v5, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 595
    iget-object v3, v0, Lru/stalker/soc/ArenaHud;->path:Landroid/graphics/Path;

    iget v5, v10, Landroid/graphics/RectF;->top:F

    const/high16 v6, 0x41000000    # 8.0f

    invoke-direct {v0, v6}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v7

    add-float/2addr v5, v7

    invoke-virtual {v3, v11, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 596
    iget-object v3, v0, Lru/stalker/soc/ArenaHud;->path:Landroid/graphics/Path;

    iget v5, v10, Landroid/graphics/RectF;->bottom:F

    invoke-direct {v0, v8}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v7

    add-float/2addr v5, v7

    invoke-virtual {v3, v11, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 597
    iget-object v3, v0, Lru/stalker/soc/ArenaHud;->path:Landroid/graphics/Path;

    const/high16 v5, 0x41200000    # 10.0f

    invoke-direct {v0, v5}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v7

    add-float/2addr v7, v2

    iget v8, v10, Landroid/graphics/RectF;->bottom:F

    invoke-direct {v0, v5}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v9

    add-float/2addr v8, v9

    invoke-virtual {v3, v7, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 598
    iget-object v3, v0, Lru/stalker/soc/ArenaHud;->path:Landroid/graphics/Path;

    invoke-direct {v0, v5}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v7

    sub-float v7, v2, v7

    iget v8, v10, Landroid/graphics/RectF;->bottom:F

    invoke-direct {v0, v5}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v5

    add-float/2addr v8, v5

    invoke-virtual {v3, v7, v8}, Landroid/graphics/Path;->lineTo(FF)V

    .line 599
    iget-object v3, v0, Lru/stalker/soc/ArenaHud;->path:Landroid/graphics/Path;

    iget v5, v10, Landroid/graphics/RectF;->bottom:F

    const/high16 v7, 0x40000000    # 2.0f

    invoke-direct {v0, v7}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v7

    add-float/2addr v5, v7

    invoke-virtual {v3, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 600
    iget-object v3, v0, Lru/stalker/soc/ArenaHud;->path:Landroid/graphics/Path;

    iget v5, v10, Landroid/graphics/RectF;->top:F

    invoke-direct {v0, v6}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v6

    add-float/2addr v5, v6

    invoke-virtual {v3, v4, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 601
    iget-object v3, v0, Lru/stalker/soc/ArenaHud;->path:Landroid/graphics/Path;

    invoke-virtual {v3}, Landroid/graphics/Path;->close()V

    .line 602
    iget-object v3, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    new-instance v23, Landroid/graphics/LinearGradient;

    iget v4, v10, Landroid/graphics/RectF;->top:F

    iget v5, v10, Landroid/graphics/RectF;->bottom:F

    const v29, -0xaf1efee

    sget-object v30, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v24, 0x0

    const/16 v26, 0x0

    const v28, -0xad9d5d2

    move/from16 v25, v4

    move/from16 v27, v5

    invoke-direct/range {v23 .. v30}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v4, v23

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 603
    iget-object v3, v0, Lru/stalker/soc/ArenaHud;->path:Landroid/graphics/Path;

    iget-object v4, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 604
    iget-object v3, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 605
    iget-object v3, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 606
    iget-object v3, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    const v4, 0x3f99999a    # 1.2f

    invoke-direct {v0, v4}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 607
    iget-object v3, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    const v4, 0x3f59999a    # 0.85f

    const v5, -0x163b96

    invoke-static {v5, v4}, Lru/stalker/soc/ArenaHud;->alpha(IF)I

    move-result v4

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 608
    iget-object v3, v0, Lru/stalker/soc/ArenaHud;->path:Landroid/graphics/Path;

    iget-object v4, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v4}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 609
    iget-object v3, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 610
    iget v3, v0, Lru/stalker/soc/ArenaHud;->timeLimit:I

    if-lez v3, :cond_16

    if-gt v12, v13, :cond_16

    move/from16 v15, v20

    goto :goto_14

    :cond_16
    const/4 v15, 0x0

    .line 611
    :goto_14
    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    div-int/lit8 v8, v12, 0x3c

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v4

    rem-int/lit8 v8, v12, 0x3c

    invoke-static {v8}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v5

    filled-new-array {v4, v5}, [Ljava/lang/Object;

    move-result-object v4

    const-string v5, "%d:%02d"

    invoke-static {v3, v5, v4}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v3

    iget v4, v10, Landroid/graphics/RectF;->top:F

    const/high16 v5, 0x41b80000    # 23.0f

    invoke-direct {v0, v5}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v5

    add-float/2addr v4, v5

    if-eqz v15, :cond_17

    const-wide/16 v5, 0x1f4

    .line 612
    div-long v5, p2, v5

    const-wide/16 v7, 0x2

    rem-long/2addr v5, v7

    const-wide/16 v7, 0x0

    cmp-long v5, v5, v7

    if-nez v5, :cond_17

    const v5, -0xb4c2

    goto :goto_15

    :cond_17
    const/4 v5, -0x1

    :goto_15
    move v6, v5

    sget-object v7, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    const/4 v8, 0x1

    const/high16 v5, 0x41900000    # 18.0f

    move-object/from16 v32, v3

    move v3, v2

    move-object/from16 v2, v32

    .line 611
    invoke-direct/range {v0 .. v8}, Lru/stalker/soc/ArenaHud;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;Z)V

    .line 613
    iget v1, v0, Lru/stalker/soc/ArenaHud;->limit:I

    if-lez v1, :cond_18

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "\u0414\u041e "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_16

    :cond_18
    const-string v1, "\u0411\u041e\u0419"

    :goto_16
    move-object v2, v1

    iget v1, v10, Landroid/graphics/RectF;->top:F

    const/high16 v4, 0x421c0000    # 39.0f

    invoke-direct {v0, v4}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v4

    add-float/2addr v4, v1

    sget-object v7, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    const/4 v8, 0x1

    const v9, 0x3e23d70a    # 0.16f

    const/high16 v5, 0x41080000    # 8.5f

    const v6, -0x163b96

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v9}, Lru/stalker/soc/ArenaHud;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;ZF)V

    return-void

    nop

    :array_0
    .array-data 4
        0x0
        0x3ee66666    # 0.45f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private drawCapture(Landroid/graphics/Canvas;IIJ)V
    .locals 26

    move-object/from16 v0, p0

    move/from16 v1, p3

    const/4 v10, -0x1

    move v6, v10

    const/4 v3, 0x0

    .line 694
    :goto_0
    iget v4, v0, Lru/stalker/soc/ArenaHud;->nPts:I

    const/4 v11, 0x1

    if-ge v3, v4, :cond_1

    iget-object v4, v0, Lru/stalker/soc/ArenaHud;->here:[I

    aget v4, v4, v3

    if-ne v4, v11, :cond_0

    iget-object v4, v0, Lru/stalker/soc/ArenaHud;->active:[Z

    aget-boolean v4, v4, v3

    if-eqz v4, :cond_0

    move v6, v3

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    if-ltz v6, :cond_11

    .line 695
    iget-boolean v3, v0, Lru/stalker/soc/ArenaHud;->tdm:Z

    if-eqz v3, :cond_11

    iget-boolean v3, v0, Lru/stalker/soc/ArenaHud;->alive:Z

    if-nez v3, :cond_2

    goto/16 :goto_a

    :cond_2
    const/high16 v3, 0x43960000    # 300.0f

    .line 696
    invoke-direct {v0, v3}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v3

    move/from16 v4, p2

    int-to-float v4, v4

    const v5, 0x3eb851ec    # 0.36f

    mul-float/2addr v5, v4

    invoke-static {v3, v5}, Ljava/lang/Math;->min(FF)F

    move-result v9

    const/high16 v3, 0x42380000    # 46.0f

    invoke-direct {v0, v3}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v3

    const/4 v5, 0x5

    .line 698
    new-array v7, v5, [F

    fill-array-data v7, :array_0

    const/4 v8, 0x0

    :goto_1
    const/high16 v12, 0x40000000    # 2.0f

    if-ge v8, v5, :cond_4

    aget v13, v7, v8

    .line 699
    iget-object v14, v0, Lru/stalker/soc/ArenaHud;->rf:Landroid/graphics/RectF;

    sub-float v15, v4, v9

    div-float/2addr v15, v12

    int-to-float v2, v1

    mul-float/2addr v2, v13

    add-float v13, v4, v9

    div-float/2addr v13, v12

    add-float v5, v2, v3

    invoke-virtual {v14, v15, v2, v13, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 700
    iget-object v2, v0, Lru/stalker/soc/ArenaHud;->rf:Landroid/graphics/RectF;

    invoke-direct {v0, v2}, Lru/stalker/soc/ArenaHud;->free(Landroid/graphics/RectF;)Z

    move-result v2

    if-eqz v2, :cond_3

    new-instance v2, Landroid/graphics/RectF;

    iget-object v5, v0, Lru/stalker/soc/ArenaHud;->rf:Landroid/graphics/RectF;

    invoke-direct {v2, v5}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    goto :goto_2

    :cond_3
    add-int/lit8 v8, v8, 0x1

    const/4 v5, 0x5

    goto :goto_1

    :cond_4
    const/4 v2, 0x0

    :goto_2
    if-nez v2, :cond_5

    .line 702
    new-instance v2, Landroid/graphics/RectF;

    sub-float v5, v4, v9

    div-float/2addr v5, v12

    int-to-float v1, v1

    const v7, 0x3f1eb852    # 0.62f

    mul-float/2addr v1, v7

    add-float/2addr v4, v9

    div-float/2addr v4, v12

    add-float/2addr v3, v1

    invoke-direct {v2, v5, v1, v4, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 703
    :cond_5
    iget-object v1, v0, Lru/stalker/soc/ArenaHud;->prog:[I

    aget v13, v1, v6

    iget-object v1, v0, Lru/stalker/soc/ArenaHud;->owner:[I

    aget v1, v1, v6

    .line 704
    iget-object v3, v0, Lru/stalker/soc/ArenaHud;->n1:[I

    aget v3, v3, v6

    if-lez v3, :cond_6

    iget-object v3, v0, Lru/stalker/soc/ArenaHud;->n2:[I

    aget v3, v3, v6

    if-lez v3, :cond_6

    move/from16 v16, v11

    goto :goto_3

    :cond_6
    const/16 v16, 0x0

    :goto_3
    const/4 v14, 0x2

    if-eqz v16, :cond_7

    .line 705
    const-string v3, "\u041e\u0421\u041f\u0410\u0420\u0418\u0412\u0410\u0415\u0422\u0421\u042f"

    :goto_4
    move-object v15, v3

    goto :goto_5

    :cond_7
    iget v3, v0, Lru/stalker/soc/ArenaHud;->myTeam:I

    if-ne v1, v3, :cond_8

    if-eqz v1, :cond_8

    const-string v3, "\u0423\u0414\u0415\u0420\u0416\u0410\u041d\u0418\u0415"

    goto :goto_4

    :cond_8
    if-lez v13, :cond_9

    if-eq v3, v11, :cond_a

    :cond_9
    if-gez v13, :cond_b

    if-ne v3, v14, :cond_b

    .line 706
    :cond_a
    const-string v3, "\u0417\u0410\u0425\u0412\u0410\u0422"

    goto :goto_4

    :cond_b
    const-string v3, "\u041e\u0422\u0411\u0418\u0422\u042c \u0422\u041e\u0427\u041a\u0423"

    goto :goto_4

    :goto_5
    if-eqz v16, :cond_c

    const v1, -0xb4c2

    :goto_6
    move v4, v1

    goto :goto_7

    .line 707
    :cond_c
    iget v3, v0, Lru/stalker/soc/ArenaHud;->myTeam:I

    if-ne v1, v3, :cond_d

    if-eqz v1, :cond_d

    const v1, -0x163b96

    goto :goto_6

    :cond_d
    move v4, v10

    :goto_7
    const/high16 v1, 0x40c00000    # 6.0f

    .line 708
    invoke-direct {v0, v1}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v3

    const v5, 0x3f733333    # 0.95f

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v5}, Lru/stalker/soc/ArenaHud;->plate(Landroid/graphics/Canvas;Landroid/graphics/RectF;FIF)V

    move-object v1, v2

    move/from16 v16, v4

    .line 709
    iget v2, v1, Landroid/graphics/RectF;->left:F

    const/high16 v3, 0x41a00000    # 20.0f

    invoke-direct {v0, v3}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v3

    add-float/2addr v2, v3

    iget v3, v1, Landroid/graphics/RectF;->top:F

    const/high16 v4, 0x41900000    # 18.0f

    invoke-direct {v0, v4}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v4

    add-float/2addr v3, v4

    const/high16 v4, 0x41300000    # 11.0f

    move v5, v4

    invoke-direct {v0, v5}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v4

    const/high16 v8, 0x3f800000    # 1.0f

    move v14, v5

    move v5, v6

    move/from16 p2, v12

    move-wide/from16 v6, p4

    move-object v12, v1

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v8}, Lru/stalker/soc/ArenaHud;->pointBadge(Landroid/graphics/Canvas;FFFIJF)V

    move v1, v5

    .line 710
    invoke-direct {v0, v1}, Lru/stalker/soc/ArenaHud;->pointTitle(I)Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const/high16 v3, 0x43160000    # 150.0f

    invoke-direct {v0, v3}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v3

    sub-float/2addr v9, v3

    const/high16 v3, 0x41480000    # 12.5f

    invoke-direct {v0, v2, v3, v9, v11}, Lru/stalker/soc/ArenaHud;->fit(Ljava/lang/String;FFZ)Ljava/lang/String;

    move-result-object v2

    iget v3, v12, Landroid/graphics/RectF;->left:F

    const/high16 v4, 0x42180000    # 38.0f

    invoke-direct {v0, v4}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v4

    add-float/2addr v3, v4

    iget v4, v12, Landroid/graphics/RectF;->top:F

    const/high16 v5, 0x41b80000    # 23.0f

    invoke-direct {v0, v5}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v6

    add-float/2addr v4, v6

    sget-object v7, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/4 v8, 0x1

    const v9, 0x3d23d70a    # 0.04f

    move v6, v5

    const/high16 v5, 0x41480000    # 12.5f

    move/from16 v17, v6

    const v6, -0x12192a

    move/from16 v24, v1

    move/from16 v11, v17

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v9}, Lru/stalker/soc/ArenaHud;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;ZF)V

    .line 712
    iget v1, v12, Landroid/graphics/RectF;->right:F

    const/high16 v2, 0x41400000    # 12.0f

    invoke-direct {v0, v2}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v3

    sub-float v3, v1, v3

    iget v1, v12, Landroid/graphics/RectF;->top:F

    invoke-direct {v0, v11}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v4

    add-float/2addr v4, v1

    sget-object v7, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    const v9, 0x3dcccccd    # 0.1f

    const/high16 v5, 0x41380000    # 11.5f

    move-object/from16 v1, p1

    move v11, v2

    move-object v2, v15

    move/from16 v6, v16

    invoke-direct/range {v0 .. v9}, Lru/stalker/soc/ArenaHud;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;ZF)V

    move-object v6, v0

    .line 713
    iget v0, v12, Landroid/graphics/RectF;->bottom:F

    invoke-direct {v6, v14}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v1

    sub-float v9, v0, v1

    const/high16 v0, 0x40a00000    # 5.0f

    invoke-direct {v6, v0}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v7

    iget v0, v12, Landroid/graphics/RectF;->left:F

    invoke-direct {v6, v11}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v1

    add-float v17, v0, v1

    iget v0, v12, Landroid/graphics/RectF;->right:F

    invoke-direct {v6, v11}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v1

    sub-float v19, v0, v1

    add-float v0, v17, v19

    div-float v1, v0, p2

    .line 714
    iget-object v0, v6, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    const v2, 0x40ffffff    # 7.9999995f

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setColor(I)V

    div-float v21, v7, p2

    sub-float v2, v9, v21

    add-float v4, v9, v21

    .line 715
    iget-object v0, v6, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    move/from16 v22, v21

    move-object/from16 v16, p1

    move-object/from16 v23, v0

    move/from16 v18, v2

    move/from16 v20, v4

    invoke-virtual/range {v16 .. v23}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    sub-float v0, v19, v17

    div-float v0, v0, p2

    .line 716
    invoke-static {v13}, Ljava/lang/Math;->abs(I)I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v0, v3

    const/high16 v3, 0x42c80000    # 100.0f

    div-float/2addr v0, v3

    if-lez v13, :cond_e

    const/4 v3, 0x1

    goto :goto_8

    :cond_e
    const/4 v3, 0x2

    .line 717
    :goto_8
    invoke-direct {v6, v3}, Lru/stalker/soc/ArenaHud;->color(I)I

    move-result v8

    .line 718
    iget-object v3, v6, Lru/stalker/soc/ArenaHud;->glow:Landroid/graphics/Paint;

    invoke-virtual {v3, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 719
    iget-object v3, v6, Lru/stalker/soc/ArenaHud;->glow:Landroid/graphics/Paint;

    new-instance v5, Landroid/graphics/BlurMaskFilter;

    const/high16 v11, 0x40800000    # 4.0f

    invoke-direct {v6, v11}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v12

    sget-object v14, Landroid/graphics/BlurMaskFilter$Blur;->NORMAL:Landroid/graphics/BlurMaskFilter$Blur;

    invoke-direct {v5, v12, v14}, Landroid/graphics/BlurMaskFilter;-><init>(FLandroid/graphics/BlurMaskFilter$Blur;)V

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    if-lez v13, :cond_f

    move v3, v1

    sub-float v1, v3, v0

    .line 720
    iget-object v5, v6, Lru/stalker/soc/ArenaHud;->glow:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    invoke-direct {v6, v8}, Lru/stalker/soc/ArenaHud;->paintColor(I)Landroid/graphics/Paint;

    move-result-object v5

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto :goto_9

    :cond_f
    move v3, v1

    if-gez v13, :cond_10

    add-float v1, v3, v0

    .line 721
    iget-object v5, v6, Lru/stalker/soc/ArenaHud;->glow:Landroid/graphics/Paint;

    move v0, v3

    move v3, v1

    move v1, v0

    move-object/from16 v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move/from16 v25, v3

    move v3, v1

    move/from16 v1, v25

    invoke-direct {v6, v8}, Lru/stalker/soc/ArenaHud;->paintColor(I)Landroid/graphics/Paint;

    move-result-object v5

    move v0, v3

    move v3, v1

    move v1, v0

    move-object/from16 v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move v3, v1

    .line 722
    :cond_10
    :goto_9
    iget-object v0, v6, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v0, v10}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v0, 0x3f800000    # 1.0f

    .line 723
    invoke-direct {v6, v0}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v1

    sub-float v1, v3, v1

    sub-float v2, v9, v7

    invoke-direct {v6, v0}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v0

    add-float/2addr v3, v0

    add-float v4, v9, v7

    iget-object v5, v6, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    move-object/from16 v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 724
    iget-object v0, v6, Lru/stalker/soc/ArenaHud;->n1:[I

    aget v0, v0, v24

    invoke-static {v0}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v6, v11}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v0

    sub-float v3, v17, v0

    invoke-direct {v6, v11}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v0

    add-float v4, v9, v0

    const/4 v0, 0x1

    invoke-direct {v6, v0}, Lru/stalker/soc/ArenaHud;->color(I)I

    move-result v0

    sget-object v7, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    const/4 v8, 0x1

    const/high16 v5, 0x41200000    # 10.0f

    move-object v1, v6

    move v6, v0

    move-object v0, v1

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v8}, Lru/stalker/soc/ArenaHud;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;Z)V

    .line 725
    iget-object v1, v0, Lru/stalker/soc/ArenaHud;->n2:[I

    aget v1, v1, v24

    invoke-static {v1}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v11}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v1

    add-float v3, v19, v1

    invoke-direct {v0, v11}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v1

    add-float v4, v9, v1

    const/4 v1, 0x2

    invoke-direct {v0, v1}, Lru/stalker/soc/ArenaHud;->color(I)I

    move-result v6

    sget-object v7, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v8}, Lru/stalker/soc/ArenaHud;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;Z)V

    :cond_11
    :goto_a
    return-void

    nop

    :array_0
    .array-data 4
        0x3f28f5c3    # 0.66f
        0x3f19999a    # 0.6f
        0x3f3851ec    # 0.72f
        0x3f0a3d71    # 0.54f
        0x3f47ae14    # 0.78f
    .end array-data
.end method

.method private drawDeath(Landroid/graphics/Canvas;IIJ)V
    .locals 13

    .line 843
    iget-boolean v1, p0, Lru/stalker/soc/ArenaHud;->alive:Z

    if-nez v1, :cond_8

    iget-wide v1, p0, Lru/stalker/soc/ArenaHud;->deadAt:J

    const-wide/16 v3, 0x0

    cmp-long v3, v1, v3

    if-nez v3, :cond_0

    goto/16 :goto_4

    :cond_0
    sub-long v10, p4, v1

    const-wide/16 v1, 0x2328

    cmp-long v1, v10, v1

    if-lez v1, :cond_1

    goto/16 :goto_4

    :cond_1
    long-to-float v1, v10

    const/high16 v2, 0x43960000    # 300.0f

    div-float/2addr v1, v2

    const/high16 v2, 0x3f800000    # 1.0f

    .line 846
    invoke-static {v2, v1}, Ljava/lang/Math;->min(FF)F

    move-result v12

    move/from16 v1, p3

    int-to-float v1, v1

    const v2, 0x3f0f5c29    # 0.56f

    mul-float v4, v1, v2

    .line 847
    iget-object v1, p0, Lru/stalker/soc/ArenaHud;->killedBy:Ljava/lang/String;

    const-string v2, "\u0432\u044b\u0431\u0440\u043e\u0441"

    if-nez v1, :cond_2

    const-string v1, "\u0412\u042b \u041f\u041e\u0413\u0418\u0411\u041b\u0418"

    goto :goto_0

    :cond_2
    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_3

    const-string v1, "\u041d\u0410\u041a\u0420\u042b\u041b\u041e \u0412\u042b\u0411\u0420\u041e\u0421\u041e\u041c"

    goto :goto_0

    :cond_3
    iget-object v1, p0, Lru/stalker/soc/ArenaHud;->killedBy:Ljava/lang/String;

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v3}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v5, "\u0412\u0410\u0421 \u0423\u0411\u0418\u041b "

    invoke-direct {v3, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    .line 848
    :goto_0
    iget-object v3, p0, Lru/stalker/soc/ArenaHud;->killedBy:Ljava/lang/String;

    if-eqz v3, :cond_5

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_4

    goto :goto_1

    :cond_4
    iget v2, p0, Lru/stalker/soc/ArenaHud;->killedByTeam:I

    invoke-direct {p0, v2}, Lru/stalker/soc/ArenaHud;->color(I)I

    move-result v2

    goto :goto_2

    :cond_5
    :goto_1
    const v2, -0xb4c2

    :goto_2
    int-to-float v3, p2

    const v5, 0x3f19999a    # 0.6f

    mul-float/2addr v5, v3

    const/4 v6, 0x1

    const/high16 v7, 0x41a00000    # 20.0f

    .line 849
    invoke-direct {p0, v1, v7, v5, v6}, Lru/stalker/soc/ArenaHud;->fit(Ljava/lang/String;FFZ)Ljava/lang/String;

    move-result-object v1

    const/high16 v5, 0x40000000    # 2.0f

    div-float/2addr v3, v5

    invoke-static {v2, v12}, Lru/stalker/soc/ArenaHud;->alpha(IF)I

    move-result v6

    sget-object v7, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    const/4 v8, 0x1

    const v9, 0x3d75c28f    # 0.06f

    const/high16 v5, 0x41a00000    # 20.0f

    move-object v0, p0

    move-object v2, v1

    move-object v1, p1

    invoke-direct/range {v0 .. v9}, Lru/stalker/soc/ArenaHud;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;ZF)V

    move v9, v4

    .line 850
    iget-object v1, p0, Lru/stalker/soc/ArenaHud;->killedWith:Ljava/lang/String;

    if-eqz v1, :cond_6

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_6

    iget-object v2, p0, Lru/stalker/soc/ArenaHud;->killedWith:Ljava/lang/String;

    const/high16 v1, 0x41900000    # 18.0f

    invoke-direct {p0, v1}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v1

    add-float v4, v9, v1

    const v1, -0x12192a

    invoke-static {v1, v12}, Lru/stalker/soc/ArenaHud;->alpha(IF)I

    move-result v6

    sget-object v7, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    const/4 v8, 0x0

    const/high16 v5, 0x41400000    # 12.0f

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v8}, Lru/stalker/soc/ArenaHud;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;Z)V

    :cond_6
    const-wide/16 v1, 0x3e8

    .line 851
    div-long/2addr v10, v1

    long-to-int v1, v10

    rsub-int/lit8 v1, v1, 0x5

    const/4 v2, 0x0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(II)I

    move-result v1

    if-lez v1, :cond_7

    .line 852
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "\u041e\u0411\u0420\u0410\u0422\u041d\u041e \u0412 \u0411\u041e\u0419 \u0427\u0415\u0420\u0415\u0417 "

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    goto :goto_3

    :cond_7
    const-string v1, "\u0412\u041e\u0417\u0412\u0420\u0410\u0429\u0415\u041d\u0418\u0415 \u0412 \u0411\u041e\u0419\u2026"

    :goto_3
    move-object v2, v1

    const/high16 v1, 0x42180000    # 38.0f

    invoke-direct {p0, v1}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v1

    add-float v4, v9, v1

    const v1, -0x163b96

    invoke-static {v1, v12}, Lru/stalker/soc/ArenaHud;->alpha(IF)I

    move-result v6

    sget-object v7, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    const/4 v8, 0x1

    const v9, 0x3e0f5c29    # 0.14f

    const/high16 v5, 0x41300000    # 11.0f

    move-object v0, p0

    move-object v1, p1

    invoke-direct/range {v0 .. v9}, Lru/stalker/soc/ArenaHud;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;ZF)V

    :cond_8
    :goto_4
    return-void
.end method

.method private drawFeed(Landroid/graphics/Canvas;IIJ)V
    .locals 38

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 769
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 770
    iget v3, v0, Lru/stalker/soc/ArenaHud;->notices:I

    const/4 v9, 0x1

    if-ne v3, v9, :cond_0

    const-wide/16 v3, 0x1b58

    goto :goto_0

    :cond_0
    const-wide/16 v3, 0x1194

    :goto_0
    const-wide/16 v5, 0x3e8

    sub-long v10, v3, v5

    .line 772
    iget-object v5, v0, Lru/stalker/soc/ArenaHud;->feed:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->size()I

    move-result v5

    sub-int/2addr v5, v9

    :goto_1
    if-ltz v5, :cond_2

    .line 773
    iget-object v6, v0, Lru/stalker/soc/ArenaHud;->feed:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lru/stalker/soc/ArenaHud$Kill;

    iget-wide v6, v6, Lru/stalker/soc/ArenaHud$Kill;->at:J

    sub-long v6, p4, v6

    cmp-long v6, v6, v3

    if-gez v6, :cond_1

    iget-object v6, v0, Lru/stalker/soc/ArenaHud;->feed:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lru/stalker/soc/ArenaHud$Kill;

    invoke-interface {v2, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v5, v5, -0x1

    goto :goto_1

    .line 774
    :cond_2
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_3

    goto/16 :goto_19

    :cond_3
    const/high16 v3, 0x41b00000    # 22.0f

    .line 775
    invoke-direct {v0, v3}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v12

    const/high16 v3, 0x43a50000    # 330.0f

    invoke-direct {v0, v3}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v3

    move/from16 v4, p2

    int-to-float v4, v4

    const v13, 0x3eae147b    # 0.34f

    mul-float v5, v4, v13

    invoke-static {v3, v5}, Ljava/lang/Math;->min(FF)F

    move-result v14

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v3

    int-to-float v3, v3

    mul-float/2addr v3, v12

    .line 776
    iget-object v5, v0, Lru/stalker/soc/ArenaHud;->board:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->bottom:F

    const/high16 v15, 0x42200000    # 40.0f

    invoke-direct {v0, v15}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v6

    add-float/2addr v5, v6

    const/high16 v6, 0x428c0000    # 70.0f

    invoke-direct {v0, v6}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v6

    invoke-static {v5, v6}, Ljava/lang/Math;->max(FF)F

    move-result v5

    const v6, 0x7f7fffff    # Float.MAX_VALUE

    move/from16 p2, v13

    const/4 v13, 0x0

    const/16 v16, 0x0

    :goto_2
    const/4 v8, 0x2

    const/high16 v7, 0x41200000    # 10.0f

    const/16 v19, 0x0

    if-ge v13, v8, :cond_9

    move/from16 v9, p3

    move v8, v5

    :goto_3
    int-to-float v15, v9

    const v20, 0x3f19999a    # 0.6f

    mul-float v15, v15, v20

    cmpg-float v15, v8, v15

    if-gez v15, :cond_8

    move/from16 v15, v19

    :goto_4
    const v20, 0x3e8f5c29    # 0.28f

    mul-float v20, v20, v4

    cmpg-float v20, v15, v20

    if-gez v20, :cond_7

    .line 783
    invoke-direct {v0, v7}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v20

    if-nez v13, :cond_4

    sub-float v20, v4, v20

    sub-float v20, v20, v15

    goto :goto_5

    :cond_4
    add-float v20, v20, v14

    add-float v20, v20, v15

    :goto_5
    move/from16 v7, v20

    move-object/from16 v20, v2

    .line 784
    iget-object v2, v0, Lru/stalker/soc/ArenaHud;->rf:Landroid/graphics/RectF;

    move/from16 v22, v3

    sub-float v3, v7, v14

    move/from16 v23, v4

    add-float v4, v8, v22

    invoke-virtual {v2, v3, v8, v7, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 785
    iget-object v2, v0, Lru/stalker/soc/ArenaHud;->rf:Landroid/graphics/RectF;

    invoke-direct {v0, v2}, Lru/stalker/soc/ArenaHud;->overlap(Landroid/graphics/RectF;)F

    move-result v2

    cmpl-float v3, v2, v19

    if-nez v3, :cond_5

    .line 786
    new-instance v2, Landroid/graphics/RectF;

    iget-object v3, v0, Lru/stalker/soc/ArenaHud;->rf:Landroid/graphics/RectF;

    invoke-direct {v2, v3}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    goto :goto_6

    :cond_5
    cmpg-float v3, v2, v6

    if-gez v3, :cond_6

    .line 787
    new-instance v3, Landroid/graphics/RectF;

    iget-object v4, v0, Lru/stalker/soc/ArenaHud;->rf:Landroid/graphics/RectF;

    invoke-direct {v3, v4}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    move v6, v2

    move-object/from16 v16, v3

    :cond_6
    const/high16 v2, 0x41200000    # 10.0f

    .line 782
    invoke-direct {v0, v2}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v3

    add-float/2addr v15, v3

    move-object/from16 v2, v20

    move/from16 v3, v22

    move/from16 v4, v23

    const/high16 v7, 0x41200000    # 10.0f

    goto :goto_4

    :cond_7
    move-object/from16 v20, v2

    move/from16 v22, v3

    move/from16 v23, v4

    const/high16 v2, 0x41600000    # 14.0f

    .line 781
    invoke-direct {v0, v2}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v2

    add-float/2addr v8, v2

    move-object/from16 v2, v20

    const/high16 v7, 0x41200000    # 10.0f

    goto :goto_3

    :cond_8
    move-object/from16 v20, v2

    move/from16 v22, v3

    move/from16 v23, v4

    add-int/lit8 v13, v13, 0x1

    const/4 v9, 0x1

    const/high16 v15, 0x42200000    # 40.0f

    goto/16 :goto_2

    :cond_9
    move-object/from16 v20, v2

    move/from16 v22, v3

    move/from16 v23, v4

    const/4 v2, 0x0

    :goto_6
    if-nez v2, :cond_b

    if-eqz v16, :cond_a

    move-object/from16 v2, v16

    goto :goto_7

    .line 789
    :cond_a
    new-instance v2, Landroid/graphics/RectF;

    const/high16 v3, 0x41200000    # 10.0f

    invoke-direct {v0, v3}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v4

    sub-float v4, v23, v4

    sub-float/2addr v4, v14

    invoke-direct {v0, v3}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v3

    sub-float v3, v23, v3

    add-float v6, v5, v22

    invoke-direct {v2, v4, v5, v3, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    :cond_b
    :goto_7
    move-object v9, v2

    .line 790
    invoke-virtual {v9}, Landroid/graphics/RectF;->centerX()F

    move-result v2

    const/high16 v13, 0x40000000    # 2.0f

    div-float v4, v23, v13

    cmpl-float v2, v2, v4

    if-lez v2, :cond_c

    const/4 v15, 0x1

    goto :goto_8

    :cond_c
    const/4 v15, 0x0

    .line 791
    :goto_8
    iget v2, v9, Landroid/graphics/RectF;->top:F

    .line 792
    invoke-interface/range {v20 .. v20}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v16

    move/from16 v20, v2

    :goto_9
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_21

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v7, v2

    check-cast v7, Lru/stalker/soc/ArenaHud$Kill;

    .line 793
    iget-wide v2, v7, Lru/stalker/soc/ArenaHud$Kill;->at:J

    sub-long v2, p4, v2

    cmp-long v4, v2, v10

    const/high16 v5, 0x3f800000    # 1.0f

    move/from16 v21, v14

    if-lez v4, :cond_d

    sub-long v13, v2, v10

    long-to-float v4, v13

    const/high16 v6, 0x447a0000    # 1000.0f

    div-float/2addr v4, v6

    sub-float v4, v5, v4

    goto :goto_a

    :cond_d
    long-to-float v4, v2

    const/high16 v6, 0x43200000    # 160.0f

    div-float/2addr v4, v6

    .line 794
    invoke-static {v5, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    :goto_a
    move v13, v4

    const-wide/16 v22, 0xdc

    cmp-long v4, v2, v22

    if-gez v4, :cond_f

    long-to-float v2, v2

    const/high16 v3, 0x435c0000    # 220.0f

    div-float/2addr v2, v3

    sub-float/2addr v5, v2

    const/high16 v14, 0x42200000    # 40.0f

    .line 795
    invoke-direct {v0, v14}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v2

    mul-float/2addr v5, v2

    if-eqz v15, :cond_e

    const/4 v2, 0x1

    goto :goto_b

    :cond_e
    const/4 v2, -0x1

    :goto_b
    int-to-float v2, v2

    mul-float/2addr v5, v2

    goto :goto_c

    :cond_f
    const/high16 v14, 0x42200000    # 40.0f

    move/from16 v5, v19

    .line 796
    :goto_c
    iget v2, v7, Lru/stalker/soc/ArenaHud$Kill;->flags:I

    const/4 v8, 0x2

    if-ne v2, v8, :cond_10

    const-string v2, "\u043d\u0430\u043a\u0440\u044b\u043b\u043e \u0432\u044b\u0431\u0440\u043e\u0441\u043e\u043c"

    goto :goto_d

    :cond_10
    iget v2, v7, Lru/stalker/soc/ArenaHud$Kill;->flags:I

    const/4 v3, 0x1

    if-ne v2, v3, :cond_11

    const-string v2, "\u043f\u043e\u0433\u0438\u0431"

    goto :goto_d

    :cond_11
    iget-object v2, v7, Lru/stalker/soc/ArenaHud$Kill;->weapon:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_12

    const-string v2, "\u0443\u0431\u0438\u043b"

    goto :goto_d

    :cond_12
    iget-object v2, v7, Lru/stalker/soc/ArenaHud$Kill;->weapon:Ljava/lang/String;

    .line 797
    :goto_d
    iget-object v3, v7, Lru/stalker/soc/ArenaHud$Kill;->killer:Ljava/lang/String;

    mul-float v4, v21, p2

    const/high16 v6, 0x41380000    # 11.5f

    const/4 v14, 0x1

    invoke-direct {v0, v3, v6, v4, v14}, Lru/stalker/soc/ArenaHud;->fit(Ljava/lang/String;FFZ)Ljava/lang/String;

    move-result-object v3

    iget-object v8, v7, Lru/stalker/soc/ArenaHud$Kill;->victim:Ljava/lang/String;

    invoke-direct {v0, v8, v6, v4, v14}, Lru/stalker/soc/ArenaHud;->fit(Ljava/lang/String;FFZ)Ljava/lang/String;

    move-result-object v8

    .line 798
    iget-object v4, v0, Lru/stalker/soc/ArenaHud;->tp:Landroid/graphics/Paint;

    sget-object v14, Lru/stalker/soc/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v4, v14}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 799
    iget-object v4, v0, Lru/stalker/soc/ArenaHud;->tp:Landroid/graphics/Paint;

    invoke-direct {v0, v6}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v6

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 800
    iget-object v4, v0, Lru/stalker/soc/ArenaHud;->tp:Landroid/graphics/Paint;

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v14

    iget-object v4, v7, Lru/stalker/soc/ArenaHud$Kill;->killer:Ljava/lang/String;

    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    const/high16 v6, 0x41000000    # 8.0f

    if-eqz v4, :cond_13

    move/from16 v4, v19

    goto :goto_e

    :cond_13
    iget-object v4, v0, Lru/stalker/soc/ArenaHud;->tp:Landroid/graphics/Paint;

    invoke-virtual {v4, v3}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v4

    invoke-direct {v0, v6}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v22

    add-float v4, v4, v22

    .line 801
    :goto_e
    iget-object v6, v0, Lru/stalker/soc/ArenaHud;->tp:Landroid/graphics/Paint;

    move-object/from16 v23, v3

    sget-object v3, Lru/stalker/soc/SocialArt;->COND_REG:Landroid/graphics/Typeface;

    invoke-virtual {v6, v3}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 802
    iget-object v3, v0, Lru/stalker/soc/ArenaHud;->tp:Landroid/graphics/Paint;

    const/high16 v6, 0x41280000    # 10.5f

    invoke-direct {v0, v6}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v6

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 803
    iget-object v3, v0, Lru/stalker/soc/ArenaHud;->tp:Landroid/graphics/Paint;

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result v3

    const/high16 v6, 0x41400000    # 12.0f

    invoke-direct {v0, v6}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v6

    add-float v24, v3, v6

    .line 804
    iget-boolean v3, v7, Lru/stalker/soc/ArenaHud$Kill;->hs:Z

    if-eqz v3, :cond_14

    const/high16 v3, 0x41880000    # 17.0f

    invoke-direct {v0, v3}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v3

    goto :goto_f

    :cond_14
    move/from16 v3, v19

    :goto_f
    iget v6, v7, Lru/stalker/soc/ArenaHud$Kill;->streak:I

    move-object/from16 v25, v8

    const/high16 v8, 0x41d00000    # 26.0f

    move-wide/from16 v26, v10

    const/4 v10, 0x3

    if-lt v6, v10, :cond_15

    invoke-direct {v0, v8}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v6

    goto :goto_10

    :cond_15
    move/from16 v6, v19

    :goto_10
    add-float/2addr v3, v6

    add-float v4, v4, v24

    add-float/2addr v4, v14

    add-float/2addr v4, v3

    const/high16 v11, 0x41900000    # 18.0f

    .line 805
    invoke-direct {v0, v11}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v3

    add-float/2addr v4, v3

    move/from16 v3, v21

    invoke-static {v3, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    if-eqz v15, :cond_16

    .line 806
    iget v6, v9, Landroid/graphics/RectF;->right:F

    goto :goto_11

    :cond_16
    iget v6, v9, Landroid/graphics/RectF;->left:F

    add-float/2addr v6, v4

    :goto_11
    add-float/2addr v6, v5

    .line 807
    iget-object v5, v0, Lru/stalker/soc/ArenaHud;->rf:Landroid/graphics/RectF;

    sub-float v4, v6, v4

    const/high16 v10, 0x40000000    # 2.0f

    invoke-direct {v0, v10}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v28

    add-float v8, v20, v28

    add-float v28, v20, v12

    invoke-direct {v0, v10}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v29

    sub-float v10, v28, v29

    invoke-virtual {v5, v4, v8, v6, v10}, Landroid/graphics/RectF;->set(FFFF)V

    .line 808
    iget-object v4, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    new-instance v30, Landroid/graphics/LinearGradient;

    iget-object v5, v0, Lru/stalker/soc/ArenaHud;->rf:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->left:F

    iget-object v6, v0, Lru/stalker/soc/ArenaHud;->rf:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->right:F

    const/high16 v8, -0x38000000    # -131072.0f

    const/4 v10, 0x0

    if-eqz v15, :cond_17

    invoke-static {v10, v13}, Lru/stalker/soc/ArenaHud;->alpha(IF)I

    move-result v18

    goto :goto_12

    :cond_17
    invoke-static {v8, v13}, Lru/stalker/soc/ArenaHud;->alpha(IF)I

    move-result v18

    :goto_12
    move/from16 v35, v18

    if-eqz v15, :cond_18

    .line 809
    invoke-static {v8, v13}, Lru/stalker/soc/ArenaHud;->alpha(IF)I

    move-result v8

    goto :goto_13

    :cond_18
    invoke-static {v10, v13}, Lru/stalker/soc/ArenaHud;->alpha(IF)I

    move-result v8

    :goto_13
    move/from16 v36, v8

    sget-object v37, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v32, 0x0

    const/16 v34, 0x0

    move/from16 v31, v5

    move/from16 v33, v6

    invoke-direct/range {v30 .. v37}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v5, v30

    .line 808
    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 810
    iget-object v4, v0, Lru/stalker/soc/ArenaHud;->rf:Landroid/graphics/RectF;

    const/high16 v8, 0x40800000    # 4.0f

    invoke-direct {v0, v8}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v5

    invoke-direct {v0, v8}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v6

    iget-object v8, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v5, v6, v8}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 811
    iget-object v4, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    const/4 v8, 0x0

    invoke-virtual {v4, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 812
    iget-boolean v4, v7, Lru/stalker/soc/ArenaHud$Kill;->mine:Z

    const/high16 v6, 0x40200000    # 2.5f

    if-eqz v4, :cond_1b

    .line 813
    iget-object v4, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    iget-object v5, v0, Lru/stalker/soc/ArenaHud;->myName:Ljava/lang/String;

    iget-object v8, v7, Lru/stalker/soc/ArenaHud$Kill;->killer:Ljava/lang/String;

    invoke-virtual {v5, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-eqz v5, :cond_19

    const v5, -0x163b96

    goto :goto_14

    :cond_19
    const v5, -0xb4c2

    :goto_14
    const v8, 0x3f666666    # 0.9f

    mul-float/2addr v8, v13

    invoke-static {v5, v8}, Lru/stalker/soc/ArenaHud;->alpha(IF)I

    move-result v5

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    if-eqz v15, :cond_1a

    .line 814
    iget-object v4, v0, Lru/stalker/soc/ArenaHud;->rf:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->right:F

    invoke-direct {v0, v6}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v5

    sub-float/2addr v4, v5

    iget-object v5, v0, Lru/stalker/soc/ArenaHud;->rf:Landroid/graphics/RectF;

    iget v5, v5, Landroid/graphics/RectF;->top:F

    iget-object v8, v0, Lru/stalker/soc/ArenaHud;->rf:Landroid/graphics/RectF;

    iget v8, v8, Landroid/graphics/RectF;->right:F

    iget-object v6, v0, Lru/stalker/soc/ArenaHud;->rf:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->bottom:F

    move/from16 v31, v3

    move v3, v5

    move v5, v6

    iget-object v6, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    move-object/from16 v17, v2

    move v2, v4

    move v4, v8

    const/high16 v8, 0x41000000    # 8.0f

    const/high16 v10, 0x40200000    # 2.5f

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto :goto_15

    :cond_1a
    move-object/from16 v17, v2

    move/from16 v31, v3

    move v10, v6

    const/high16 v8, 0x41000000    # 8.0f

    .line 815
    iget-object v1, v0, Lru/stalker/soc/ArenaHud;->rf:Landroid/graphics/RectF;

    iget v2, v1, Landroid/graphics/RectF;->left:F

    iget-object v1, v0, Lru/stalker/soc/ArenaHud;->rf:Landroid/graphics/RectF;

    iget v3, v1, Landroid/graphics/RectF;->top:F

    iget-object v1, v0, Lru/stalker/soc/ArenaHud;->rf:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->left:F

    invoke-direct {v0, v10}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v4

    add-float/2addr v4, v1

    iget-object v1, v0, Lru/stalker/soc/ArenaHud;->rf:Landroid/graphics/RectF;

    iget v5, v1, Landroid/graphics/RectF;->bottom:F

    iget-object v6, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    goto :goto_15

    :cond_1b
    move-object/from16 v17, v2

    move/from16 v31, v3

    move v10, v6

    const/high16 v8, 0x41000000    # 8.0f

    .line 817
    :goto_15
    iget-object v1, v0, Lru/stalker/soc/ArenaHud;->rf:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->right:F

    invoke-direct {v0, v8}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v2

    sub-float v3, v1, v2

    const v1, 0x3f2e147b    # 0.68f

    mul-float/2addr v1, v12

    add-float v4, v20, v1

    .line 818
    iget v1, v7, Lru/stalker/soc/ArenaHud$Kill;->vt:I

    invoke-direct {v0, v1}, Lru/stalker/soc/ArenaHud;->color(I)I

    move-result v1

    invoke-static {v1, v13}, Lru/stalker/soc/ArenaHud;->alpha(IF)I

    move-result v6

    move-object v2, v7

    sget-object v7, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    const/4 v8, 0x1

    const/high16 v5, 0x41380000    # 11.5f

    move-object/from16 v1, p1

    move-object v11, v2

    move-object/from16 v2, v25

    const/16 v18, 0x0

    invoke-direct/range {v0 .. v8}, Lru/stalker/soc/ArenaHud;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;Z)V

    const/high16 v2, 0x40c00000    # 6.0f

    .line 819
    invoke-direct {v0, v2}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v2

    add-float/2addr v14, v2

    sub-float/2addr v3, v14

    .line 820
    iget-boolean v2, v11, Lru/stalker/soc/ArenaHud$Kill;->hs:Z

    if-eqz v2, :cond_1d

    .line 821
    const-string v2, "headshot"

    invoke-direct {v0, v2}, Lru/stalker/soc/ArenaHud;->badge(Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    if-eqz v2, :cond_1c

    .line 823
    iget-object v5, v0, Lru/stalker/soc/ArenaHud;->tmp:Landroid/graphics/RectF;

    const/high16 v6, 0x41800000    # 16.0f

    invoke-direct {v0, v6}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v6

    sub-float v6, v3, v6

    invoke-direct {v0, v10}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v7

    add-float v7, v20, v7

    invoke-direct {v0, v10}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v8

    sub-float v8, v28, v8

    invoke-virtual {v5, v6, v7, v3, v8}, Landroid/graphics/RectF;->set(FFFF)V

    .line 824
    iget-object v5, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    const/high16 v6, 0x437f0000    # 255.0f

    mul-float/2addr v6, v13

    invoke-static {v6}, Ljava/lang/Math;->round(F)I

    move-result v6

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 825
    iget-object v5, v0, Lru/stalker/soc/ArenaHud;->tmp:Landroid/graphics/RectF;

    iget-object v6, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    const/4 v10, 0x0

    invoke-virtual {v1, v2, v10, v5, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 826
    iget-object v2, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    const/16 v5, 0xff

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setAlpha(I)V

    goto :goto_16

    :cond_1c
    const/4 v10, 0x0

    :goto_16
    const/high16 v2, 0x41900000    # 18.0f

    .line 828
    invoke-direct {v0, v2}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v2

    sub-float/2addr v3, v2

    goto :goto_17

    :cond_1d
    const/4 v10, 0x0

    .line 830
    :goto_17
    iget v2, v11, Lru/stalker/soc/ArenaHud$Kill;->flags:I

    const/4 v14, 0x2

    if-ne v2, v14, :cond_1e

    const/16 v2, -0x7080

    goto :goto_18

    :cond_1e
    const v2, -0x363230

    :goto_18
    invoke-static {v2, v13}, Lru/stalker/soc/ArenaHud;->alpha(IF)I

    move-result v6

    sget-object v7, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    const/4 v8, 0x0

    const/high16 v5, 0x41280000    # 10.5f

    move-object/from16 v2, v17

    invoke-direct/range {v0 .. v8}, Lru/stalker/soc/ArenaHud;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;Z)V

    const/high16 v1, 0x40800000    # 4.0f

    .line 831
    invoke-direct {v0, v1}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v1

    sub-float v24, v24, v1

    sub-float v3, v3, v24

    .line 832
    iget v1, v11, Lru/stalker/soc/ArenaHud$Kill;->streak:I

    const/4 v2, 0x3

    if-lt v1, v2, :cond_1f

    .line 833
    iget v1, v11, Lru/stalker/soc/ArenaHud$Kill;->streak:I

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v5, "\u00d7"

    invoke-direct {v2, v5}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const v1, -0x163b96

    invoke-static {v1, v13}, Lru/stalker/soc/ArenaHud;->alpha(IF)I

    move-result v6

    sget-object v7, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    const/4 v8, 0x1

    const/high16 v5, 0x41300000    # 11.0f

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v8}, Lru/stalker/soc/ArenaHud;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;Z)V

    const/high16 v1, 0x41d00000    # 26.0f

    .line 834
    invoke-direct {v0, v1}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v1

    sub-float/2addr v3, v1

    .line 836
    :cond_1f
    iget-object v1, v11, Lru/stalker/soc/ArenaHud$Kill;->killer:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_20

    iget v1, v11, Lru/stalker/soc/ArenaHud$Kill;->kt:I

    invoke-direct {v0, v1}, Lru/stalker/soc/ArenaHud;->color(I)I

    move-result v1

    invoke-static {v1, v13}, Lru/stalker/soc/ArenaHud;->alpha(IF)I

    move-result v6

    sget-object v7, Landroid/graphics/Paint$Align;->RIGHT:Landroid/graphics/Paint$Align;

    const/4 v8, 0x1

    const/high16 v5, 0x41380000    # 11.5f

    move-object/from16 v1, p1

    move-object/from16 v2, v23

    invoke-direct/range {v0 .. v8}, Lru/stalker/soc/ArenaHud;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;Z)V

    :cond_20
    const/high16 v13, 0x40000000    # 2.0f

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move-wide/from16 v10, v26

    move/from16 v20, v28

    move/from16 v14, v31

    goto/16 :goto_9

    :cond_21
    :goto_19
    return-void
.end method

.method private drawMarkers(Landroid/graphics/Canvas;IIJ)V
    .locals 16

    move-object/from16 v0, p0

    .line 672
    iget v1, v0, Lru/stalker/soc/ArenaHud;->nPts:I

    if-nez v1, :cond_0

    goto/16 :goto_8

    :cond_0
    move/from16 v1, p2

    int-to-float v9, v1

    const/high16 v2, 0x40000000    # 2.0f

    div-float v10, v9, v2

    move/from16 v3, p3

    int-to-float v11, v3

    div-float v12, v11, v2

    .line 673
    invoke-static/range {p2 .. p3}, Ljava/lang/Math;->min(II)I

    move-result v1

    int-to-float v13, v1

    const/4 v5, 0x0

    .line 674
    :goto_0
    iget v1, v0, Lru/stalker/soc/ArenaHud;->nPts:I

    if-ge v5, v1, :cond_a

    .line 675
    iget-object v1, v0, Lru/stalker/soc/ArenaHud;->here:[I

    aget v1, v1, v5

    const/4 v2, 0x1

    if-eq v1, v2, :cond_9

    iget-object v1, v0, Lru/stalker/soc/ArenaHud;->sx:[F

    aget v1, v1, v5

    const/high16 v3, -0x41000000    # -0.5f

    cmpg-float v3, v1, v3

    if-gez v3, :cond_1

    goto/16 :goto_6

    :cond_1
    mul-float/2addr v1, v9

    .line 676
    iget-object v3, v0, Lru/stalker/soc/ArenaHud;->sy:[F

    aget v3, v3, v5

    mul-float/2addr v3, v11

    const/high16 v4, 0x41d00000    # 26.0f

    .line 677
    invoke-direct {v0, v4}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v4

    iget-object v6, v0, Lru/stalker/soc/ArenaHud;->board:Landroid/graphics/RectF;

    iget v6, v6, Landroid/graphics/RectF;->bottom:F

    const/high16 v7, 0x42700000    # 60.0f

    invoke-direct {v0, v7}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v7

    add-float/2addr v6, v7

    .line 678
    iget-object v7, v0, Lru/stalker/soc/ArenaHud;->vis:[Z

    aget-boolean v7, v7, v5

    if-eqz v7, :cond_3

    cmpg-float v7, v1, v4

    if-ltz v7, :cond_3

    sub-float v7, v9, v4

    cmpl-float v7, v1, v7

    if-gtz v7, :cond_3

    cmpg-float v7, v3, v6

    if-ltz v7, :cond_3

    sub-float v7, v11, v4

    cmpl-float v7, v3, v7

    if-lez v7, :cond_2

    goto :goto_1

    :cond_2
    const/4 v15, 0x0

    goto :goto_2

    :cond_3
    :goto_1
    move v15, v2

    :goto_2
    sub-float v2, v9, v4

    .line 679
    invoke-static {v2, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v4, v1}, Ljava/lang/Math;->max(FF)F

    move-result v2

    sub-float v1, v11, v4

    .line 680
    invoke-static {v1, v3}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v6, v1}, Ljava/lang/Math;->max(FF)F

    move-result v3

    if-eqz v15, :cond_4

    const v1, 0x3f19999a    # 0.6f

    goto :goto_3

    :cond_4
    const/high16 v1, 0x3f800000    # 1.0f

    :goto_3
    sub-float v4, v2, v10

    float-to-double v6, v4

    sub-float v4, v3, v12

    move/from16 p3, v15

    float-to-double v14, v4

    .line 682
    invoke-static {v6, v7, v14, v15}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v6

    double-to-float v4, v6

    const v6, 0x3e23d70a    # 0.16f

    mul-float/2addr v6, v13

    cmpg-float v7, v4, v6

    if-gez v7, :cond_5

    const/high16 v7, 0x3f400000    # 0.75f

    mul-float/2addr v4, v7

    div-float/2addr v4, v6

    const/high16 v6, 0x3e800000    # 0.25f

    add-float/2addr v4, v6

    mul-float/2addr v1, v4

    .line 684
    :cond_5
    iget-object v4, v0, Lru/stalker/soc/ArenaHud;->rf:Landroid/graphics/RectF;

    const/high16 v6, 0x41600000    # 14.0f

    invoke-direct {v0, v6}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v7

    sub-float v7, v2, v7

    invoke-direct {v0, v6}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v8

    sub-float v8, v3, v8

    invoke-direct {v0, v6}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v6

    add-float/2addr v6, v2

    const/high16 v14, 0x41f00000    # 30.0f

    invoke-direct {v0, v14}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v14

    add-float/2addr v14, v3

    invoke-virtual {v4, v7, v8, v6, v14}, Landroid/graphics/RectF;->set(FFFF)V

    .line 685
    iget-object v4, v0, Lru/stalker/soc/ArenaHud;->rf:Landroid/graphics/RectF;

    invoke-direct {v0, v4}, Lru/stalker/soc/ArenaHud;->free(Landroid/graphics/RectF;)Z

    move-result v4

    if-nez v4, :cond_6

    const v4, 0x3eb33333    # 0.35f

    mul-float/2addr v1, v4

    :cond_6
    move v8, v1

    if-eqz p3, :cond_7

    const/high16 v1, 0x41200000    # 10.0f

    goto :goto_4

    :cond_7
    const/high16 v1, 0x41400000    # 12.0f

    .line 686
    :goto_4
    invoke-direct {v0, v1}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v4

    move-object/from16 v1, p1

    move-wide/from16 v6, p4

    invoke-direct/range {v0 .. v8}, Lru/stalker/soc/ArenaHud;->pointBadge(Landroid/graphics/Canvas;FFFIJF)V

    move v14, v5

    .line 687
    iget-object v1, v0, Lru/stalker/soc/ArenaHud;->dist:[F

    aget v1, v1, v14

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " \u043c"

    invoke-virtual {v4, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    if-eqz p3, :cond_8

    const/high16 v4, 0x41c00000    # 24.0f

    goto :goto_5

    :cond_8
    const/high16 v4, 0x41d80000    # 27.0f

    :goto_5
    invoke-direct {v0, v4}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v4

    add-float/2addr v4, v3

    const v3, -0x12192a

    invoke-static {v3, v8}, Lru/stalker/soc/ArenaHud;->alpha(IF)I

    move-result v6

    sget-object v7, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    const/4 v8, 0x1

    const/high16 v5, 0x41200000    # 10.0f

    move v3, v2

    move-object v2, v1

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v8}, Lru/stalker/soc/ArenaHud;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;Z)V

    goto :goto_7

    :cond_9
    :goto_6
    move v14, v5

    :goto_7
    add-int/lit8 v5, v14, 0x1

    move-object/from16 v0, p0

    goto/16 :goto_0

    :cond_a
    :goto_8
    return-void
.end method

.method private drawPointsRow(Landroid/graphics/Canvas;J)F
    .locals 13

    .line 618
    iget-boolean v1, p0, Lru/stalker/soc/ArenaHud;->tdm:Z

    if-eqz v1, :cond_4

    iget v1, p0, Lru/stalker/soc/ArenaHud;->nPts:I

    if-nez v1, :cond_0

    goto/16 :goto_2

    .line 619
    :cond_0
    iget-object v1, p0, Lru/stalker/soc/ArenaHud;->board:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    const/high16 v2, 0x41c80000    # 25.0f

    invoke-direct {p0, v2}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v2

    add-float v3, v1, v2

    const/high16 v1, 0x41400000    # 12.0f

    invoke-direct {p0, v1}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v4

    const/high16 v1, 0x42080000    # 34.0f

    invoke-direct {p0, v1}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v9

    iget-object v1, p0, Lru/stalker/soc/ArenaHud;->board:Landroid/graphics/RectF;

    invoke-virtual {v1}, Landroid/graphics/RectF;->centerX()F

    move-result v10

    iget v1, p0, Lru/stalker/soc/ArenaHud;->nPts:I

    const/4 v11, 0x1

    sub-int/2addr v1, v11

    int-to-float v1, v1

    mul-float/2addr v1, v9

    const/high16 v2, 0x40000000    # 2.0f

    div-float/2addr v1, v2

    sub-float v12, v10, v1

    const/4 v1, 0x0

    move v5, v1

    .line 620
    :goto_0
    iget v1, p0, Lru/stalker/soc/ArenaHud;->nPts:I

    if-ge v5, v1, :cond_1

    int-to-float v1, v5

    mul-float/2addr v1, v9

    add-float v2, v12, v1

    const/high16 v8, 0x3f800000    # 1.0f

    move-object v0, p0

    move-object v1, p1

    move-wide v6, p2

    invoke-direct/range {v0 .. v8}, Lru/stalker/soc/ArenaHud;->pointBadge(Landroid/graphics/Canvas;FFFIJF)V

    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    .line 621
    :cond_1
    const-string v1, "shturm"

    iget-object v2, p0, Lru/stalker/soc/ArenaHud;->variant:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const-string v2, ""

    if-eqz v1, :cond_3

    iget v1, p0, Lru/stalker/soc/ArenaHud;->myTeam:I

    if-ne v1, v11, :cond_2

    const-string v2, "  \u00b7  \u0412\u042b \u0428\u0422\u0423\u0420\u041c\u0423\u0415\u0422\u0415"

    goto :goto_1

    :cond_2
    const/4 v5, 0x2

    if-ne v1, v5, :cond_3

    const-string v2, "  \u00b7  \u0412\u042b \u041e\u0411\u041e\u0420\u041e\u041d\u042f\u0415\u0422\u0415"

    .line 622
    :cond_3
    :goto_1
    invoke-direct {p0}, Lru/stalker/soc/ArenaHud;->variantName()Ljava/lang/String;

    move-result-object v1

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    add-float v11, v3, v4

    const/high16 v1, 0x41700000    # 15.0f

    invoke-direct {p0, v1}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v1

    add-float v4, v11, v1

    const v1, -0x163b96

    const v3, 0x3f666666    # 0.9f

    invoke-static {v1, v3}, Lru/stalker/soc/ArenaHud;->alpha(IF)I

    move-result v6

    sget-object v7, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    const/4 v8, 0x1

    const v9, 0x3e23d70a    # 0.16f

    const/high16 v5, 0x41180000    # 9.5f

    move-object v0, p0

    move-object v1, p1

    move v3, v10

    invoke-direct/range {v0 .. v9}, Lru/stalker/soc/ArenaHud;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;ZF)V

    const/high16 v1, 0x41a00000    # 20.0f

    .line 623
    invoke-direct {p0, v1}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v1

    add-float/2addr v11, v1

    return v11

    .line 618
    :cond_4
    :goto_2
    iget-object v1, p0, Lru/stalker/soc/ArenaHud;->board:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    const/high16 v2, 0x41600000    # 14.0f

    invoke-direct {p0, v2}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v2

    add-float/2addr v1, v2

    return v1
.end method

.method private drawWave(Landroid/graphics/Canvas;IIJ)V
    .locals 10

    .line 758
    iget v0, p0, Lru/stalker/soc/ArenaHud;->phase:I

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x2

    long-to-double v2, p4

    if-ne v0, v1, :cond_1

    const-wide v4, 0x4066800000000000L    # 180.0

    div-double/2addr v2, v4

    .line 759
    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v0, v2

    const v2, 0x3e0f5c29    # 0.14f

    mul-float/2addr v0, v2

    const v2, 0x3ed70a3d    # 0.42f

    goto :goto_0

    :cond_1
    const-wide/high16 v4, 0x4079000000000000L    # 400.0

    div-double/2addr v2, v4

    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    invoke-static {v2, v3}, Ljava/lang/Math;->abs(D)D

    move-result-wide v2

    double-to-float v0, v2

    const v2, 0x3da3d70a    # 0.08f

    mul-float/2addr v0, v2

    const v2, 0x3dcccccd    # 0.1f

    :goto_0
    add-float/2addr v0, v2

    .line 760
    iget-wide v2, p0, Lru/stalker/soc/ArenaHud;->waveAt:J

    sub-long v4, p4, v2

    const-wide/16 v6, 0x384

    cmp-long v4, v4, v6

    if-gez v4, :cond_2

    sub-long/2addr p4, v2

    long-to-float p4, p4

    const/high16 p5, 0x44610000    # 900.0f

    div-float/2addr p4, p5

    const/high16 p5, 0x3f800000    # 1.0f

    sub-float/2addr p5, p4

    const p4, 0x3ee66666    # 0.45f

    mul-float/2addr p5, p4

    add-float/2addr v0, p5

    .line 761
    :cond_2
    iget-object p4, p0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    new-instance v2, Landroid/graphics/RadialGradient;

    int-to-float p5, p2

    const/high16 v3, 0x40000000    # 2.0f

    move v4, v3

    div-float v3, p5, v4

    int-to-float v9, p3

    div-float v4, v9, v4

    invoke-static {p2, p3}, Ljava/lang/Math;->max(II)I

    move-result p2

    int-to-float p2, p2

    const/high16 p3, 0x3f400000    # 0.75f

    mul-float v5, p2, p3

    const p2, -0x4fedf8

    invoke-static {p2, v0}, Lru/stalker/soc/ArenaHud;->alpha(IF)I

    move-result p2

    const/4 p3, 0x0

    filled-new-array {p3, p2}, [I

    move-result-object v6

    new-array v7, v1, [F

    fill-array-data v7, :array_0

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v2 .. v8}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    invoke-virtual {p4, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/4 v5, 0x0

    .line 763
    iget-object v8, p0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    const/4 v4, 0x0

    move-object v3, p1

    move v6, p5

    move v7, v9

    invoke-virtual/range {v3 .. v8}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 764
    iget-object p1, p0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    return-void

    nop

    :array_0
    .array-data 4
        0x3eb33333    # 0.35f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method private event([Ljava/lang/String;)V
    .locals 17

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 293
    array-length v2, v1

    const-string v9, ""

    const/4 v10, 0x1

    if-le v2, v10, :cond_0

    aget-object v2, v1, v10

    goto :goto_0

    :cond_0
    move-object v2, v9

    .line 294
    :goto_0
    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v3

    const/16 v4, 0x9

    const/4 v5, 0x7

    const/4 v6, 0x6

    const/4 v7, 0x4

    const/16 v8, 0x8

    const/4 v11, 0x5

    const/4 v12, 0x3

    const/4 v13, 0x0

    const/4 v14, 0x2

    const/4 v15, -0x1

    sparse-switch v3, :sswitch_data_0

    goto/16 :goto_1

    :sswitch_0
    const-string v3, "round"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_1

    goto/16 :goto_1

    :cond_1
    move v15, v4

    goto/16 :goto_1

    :sswitch_1
    const-string v3, "wave"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    goto/16 :goto_1

    :cond_2
    move v15, v8

    goto/16 :goto_1

    :sswitch_2
    const-string v3, "warn"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_3

    goto/16 :goto_1

    :cond_3
    move v15, v5

    goto :goto_1

    :sswitch_3
    const-string v3, "next"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_4

    goto :goto_1

    :cond_4
    move v15, v6

    goto :goto_1

    :sswitch_4
    const-string v3, "neut"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_5

    goto :goto_1

    :cond_5
    move v15, v11

    goto :goto_1

    :sswitch_5
    const-string v3, "kill"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_6

    goto :goto_1

    :cond_6
    move v15, v7

    goto :goto_1

    :sswitch_6
    const-string v3, "hot"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_7

    goto :goto_1

    :cond_7
    move v15, v12

    goto :goto_1

    :sswitch_7
    const-string v3, "cap"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_8

    goto :goto_1

    :cond_8
    move v15, v14

    goto :goto_1

    :sswitch_8
    const-string v3, "ann"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_9

    goto :goto_1

    :cond_9
    move v15, v10

    goto :goto_1

    :sswitch_9
    const-string v3, "stormed"

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_a

    goto :goto_1

    :cond_a
    move v15, v13

    :goto_1
    packed-switch v15, :pswitch_data_0

    goto/16 :goto_19

    .line 378
    :pswitch_0
    iget-object v1, v0, Lru/stalker/soc/ArenaHud;->feed:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->clear()V

    .line 379
    iget-object v1, v0, Lru/stalker/soc/ArenaHud;->variant:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "variant_"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0}, Lru/stalker/soc/ArenaHud;->variantName()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v10}, Lru/stalker/soc/ArenaHud;->team(I)Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v14}, Lru/stalker/soc/ArenaHud;->team(I)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "  \u043f\u0440\u043e\u0442\u0438\u0432  "

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-wide/16 v5, 0xc80

    const/4 v7, 0x1

    const v4, -0x163b96

    invoke-direct/range {v0 .. v7}, Lru/stalker/soc/ArenaHud;->ann(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IJZ)V

    return-void

    .line 371
    :pswitch_1
    invoke-static {v1, v12}, Lru/stalker/soc/ArenaHud;->i([Ljava/lang/String;I)I

    move-result v2

    .line 372
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    iput-wide v3, v0, Lru/stalker/soc/ArenaHud;->waveAt:J

    if-lez v2, :cond_c

    .line 373
    invoke-static {v1, v14}, Lru/stalker/soc/ArenaHud;->i([Ljava/lang/String;I)I

    move-result v1

    if-ne v1, v10, :cond_b

    const-string v1, "\u0412\u041e\u041b\u041d\u0410 \u0412\u042b\u0411\u0420\u041e\u0421\u0410"

    goto :goto_2

    :cond_b
    const-string v1, "\u0412\u0422\u041e\u0420\u0410\u042f \u0412\u041e\u041b\u041d\u0410"

    :goto_2
    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u043d\u0430\u043a\u0440\u044b\u043b\u043e: "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-wide/16 v5, 0xa28

    const/4 v7, 0x1

    move-object v2, v1

    const-string v1, "blowout_wave"

    const v4, -0xb4c2

    invoke-direct/range {v0 .. v7}, Lru/stalker/soc/ArenaHud;->ann(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IJZ)V

    return-void

    :cond_c
    const-wide/16 v5, 0x898

    const/4 v7, 0x1

    .line 374
    const-string v1, "sheltered"

    const-string v2, "\u0412\u0421\u0415 \u0412 \u0423\u041a\u0420\u042b\u0422\u0418\u0418"

    const-string v3, "\u0432\u043e\u043b\u043d\u0430 \u043f\u0440\u043e\u0448\u043b\u0430 \u0441\u0442\u043e\u0440\u043e\u043d\u043e\u0439"

    const v4, -0x830f84

    move-object/from16 v0, p0

    invoke-direct/range {v0 .. v7}, Lru/stalker/soc/ArenaHud;->ann(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IJZ)V

    return-void

    .line 368
    :pswitch_2
    const-string v1, "vybros"

    iget-object v2, v0, Lru/stalker/soc/ArenaHud;->variant:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_d

    goto :goto_3

    :cond_d
    const-string v9, " \u0438\u043b\u0438 \u043d\u0430 \u0431\u0430\u0437\u0443"

    :goto_3
    const-string v1, "\u0432 \u0443\u043a\u0440\u044b\u0442\u0438\u0435 \u2014 \u043a \u0442\u043e\u0447\u043a\u0430\u043c \u0441\u0432\u043e\u0435\u0433\u043e \u043a\u043b\u0430\u043d\u0430"

    invoke-virtual {v1, v9}, Ljava/lang/String;->concat(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-wide/16 v5, 0xc80

    const/4 v7, 0x1

    const-string v1, "blowout_warn"

    const-string v2, "\u0412\u042b\u0411\u0420\u041e\u0421"

    const v4, -0xb4c2

    invoke-direct/range {v0 .. v7}, Lru/stalker/soc/ArenaHud;->ann(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IJZ)V

    return-void

    .line 354
    :pswitch_3
    invoke-static {v1, v14}, Lru/stalker/soc/ArenaHud;->i([Ljava/lang/String;I)I

    move-result v1

    .line 355
    invoke-direct {v0, v1}, Lru/stalker/soc/ArenaHud;->pointTitle(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u0428\u0422\u0423\u0420\u041c \u00b7 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 356
    iget v1, v0, Lru/stalker/soc/ArenaHud;->myTeam:I

    if-ne v1, v10, :cond_e

    const-string v1, "\u0432\u043f\u0435\u0440\u0451\u0434 \u2014 \u0441\u043b\u0435\u0434\u0443\u044e\u0449\u0430\u044f \u0442\u043e\u0447\u043a\u0430"

    goto :goto_4

    :cond_e
    const-string v1, "\u0434\u0435\u0440\u0436\u0438\u0442\u0435 \u0441\u043b\u0435\u0434\u0443\u044e\u0449\u0443\u044e \u0442\u043e\u0447\u043a\u0443"

    :goto_4
    move-object v3, v1

    const-wide/16 v5, 0x960

    const/4 v7, 0x1

    .line 355
    const-string v1, "storm_next"

    const v4, -0x163b96

    invoke-direct/range {v0 .. v7}, Lru/stalker/soc/ArenaHud;->ann(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IJZ)V

    return-void

    .line 349
    :pswitch_4
    invoke-static {v1, v14}, Lru/stalker/soc/ArenaHud;->i([Ljava/lang/String;I)I

    move-result v2

    invoke-static {v1, v12}, Lru/stalker/soc/ArenaHud;->i([Ljava/lang/String;I)I

    move-result v1

    .line 350
    iget v3, v0, Lru/stalker/soc/ArenaHud;->myTeam:I

    if-ne v1, v3, :cond_31

    invoke-direct {v0, v2}, Lru/stalker/soc/ArenaHud;->pointTitle(I)Ljava/lang/String;

    move-result-object v1

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v2}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    const-wide/16 v5, 0x708

    const/4 v7, 0x0

    const-string v1, "lost"

    const-string v3, "\u0432\u0430\u0448 \u043a\u043b\u0430\u043d \u0442\u0435\u0440\u044f\u0435\u0442 \u0442\u043e\u0447\u043a\u0443"

    const v4, -0xb4c2

    invoke-direct/range {v0 .. v7}, Lru/stalker/soc/ArenaHud;->ann(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IJZ)V

    return-void

    .line 296
    :pswitch_5
    new-instance v15, Lru/stalker/soc/ArenaHud$Kill;

    const/4 v2, 0x0

    invoke-direct {v15, v2}, Lru/stalker/soc/ArenaHud$Kill;-><init>(Lru/stalker/soc/ArenaHud-IA;)V

    .line 297
    array-length v3, v1

    if-le v3, v14, :cond_f

    aget-object v3, v1, v14

    goto :goto_5

    :cond_f
    move-object v3, v9

    :goto_5
    iput-object v3, v15, Lru/stalker/soc/ArenaHud$Kill;->killer:Ljava/lang/String;

    .line 298
    invoke-static {v1, v12}, Lru/stalker/soc/ArenaHud;->i([Ljava/lang/String;I)I

    move-result v3

    iput v3, v15, Lru/stalker/soc/ArenaHud$Kill;->kt:I

    .line 299
    array-length v3, v1

    if-le v3, v7, :cond_10

    aget-object v3, v1, v7

    goto :goto_6

    :cond_10
    move-object v3, v9

    :goto_6
    iput-object v3, v15, Lru/stalker/soc/ArenaHud$Kill;->victim:Ljava/lang/String;

    .line 300
    invoke-static {v1, v11}, Lru/stalker/soc/ArenaHud;->i([Ljava/lang/String;I)I

    move-result v3

    iput v3, v15, Lru/stalker/soc/ArenaHud$Kill;->vt:I

    .line 301
    array-length v3, v1

    if-le v3, v6, :cond_11

    aget-object v3, v1, v6

    goto :goto_7

    :cond_11
    move-object v3, v9

    :goto_7
    iput-object v3, v15, Lru/stalker/soc/ArenaHud$Kill;->weapon:Ljava/lang/String;

    .line 302
    invoke-static {v1, v5}, Lru/stalker/soc/ArenaHud;->i([Ljava/lang/String;I)I

    move-result v3

    if-ne v3, v10, :cond_12

    move v3, v10

    goto :goto_8

    :cond_12
    move v3, v13

    :goto_8
    iput-boolean v3, v15, Lru/stalker/soc/ArenaHud$Kill;->hs:Z

    .line 303
    invoke-static {v1, v8}, Lru/stalker/soc/ArenaHud;->i([Ljava/lang/String;I)I

    move-result v3

    iput v3, v15, Lru/stalker/soc/ArenaHud$Kill;->streak:I

    .line 304
    invoke-static {v1, v4}, Lru/stalker/soc/ArenaHud;->i([Ljava/lang/String;I)I

    move-result v1

    iput v1, v15, Lru/stalker/soc/ArenaHud$Kill;->flags:I

    .line 305
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v3

    iput-wide v3, v15, Lru/stalker/soc/ArenaHud$Kill;->at:J

    .line 306
    iget-object v1, v0, Lru/stalker/soc/ArenaHud;->myName:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_14

    iget-object v1, v0, Lru/stalker/soc/ArenaHud;->myName:Ljava/lang/String;

    iget-object v3, v15, Lru/stalker/soc/ArenaHud$Kill;->killer:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_13

    iget-object v1, v0, Lru/stalker/soc/ArenaHud;->myName:Ljava/lang/String;

    iget-object v3, v15, Lru/stalker/soc/ArenaHud$Kill;->victim:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_14

    :cond_13
    move v1, v10

    goto :goto_9

    :cond_14
    move v1, v13

    :goto_9
    iput-boolean v1, v15, Lru/stalker/soc/ArenaHud$Kill;->mine:Z

    .line 307
    iget v1, v0, Lru/stalker/soc/ArenaHud;->notices:I

    if-eq v1, v14, :cond_16

    .line 308
    iget-object v1, v0, Lru/stalker/soc/ArenaHud;->feed:Ljava/util/List;

    invoke-interface {v1, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 309
    iget v1, v0, Lru/stalker/soc/ArenaHud;->notices:I

    if-ne v1, v10, :cond_15

    goto :goto_a

    :cond_15
    move v11, v12

    .line 310
    :goto_a
    iget-object v1, v0, Lru/stalker/soc/ArenaHud;->feed:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result v1

    if-le v1, v11, :cond_16

    iget-object v1, v0, Lru/stalker/soc/ArenaHud;->feed:Ljava/util/List;

    invoke-interface {v1, v13}, Ljava/util/List;->remove(I)Ljava/lang/Object;

    .line 313
    :cond_16
    iget v1, v15, Lru/stalker/soc/ArenaHud$Kill;->flags:I

    if-nez v1, :cond_18

    iget-object v1, v15, Lru/stalker/soc/ArenaHud$Kill;->killer:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_18

    .line 314
    iget-object v1, v0, Lru/stalker/soc/ArenaHud;->myName:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_17

    iget-object v1, v0, Lru/stalker/soc/ArenaHud;->myName:Ljava/lang/String;

    iget-object v3, v15, Lru/stalker/soc/ArenaHud$Kill;->killer:Ljava/lang/String;

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_17

    iget-object v1, v15, Lru/stalker/soc/ArenaHud$Kill;->victim:Ljava/lang/String;

    iget-object v3, v0, Lru/stalker/soc/ArenaHud;->lastKiller:Ljava/util/Map;

    iget-object v4, v0, Lru/stalker/soc/ArenaHud;->myName:Ljava/lang/String;

    invoke-interface {v3, v4}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_17

    .line 315
    iget-object v1, v15, Lru/stalker/soc/ArenaHud$Kill;->victim:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u0432\u044b \u043e\u0442\u043e\u043c\u0441\u0442\u0438\u043b\u0438 "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const/4 v7, 0x1

    const/4 v8, 0x1

    const-string v1, "revenge"

    move-object v4, v2

    const-string v2, "\u041c\u0415\u0421\u0422\u042c"

    move-object v5, v4

    const v4, -0xa2b1

    move-object v11, v5

    const-wide/16 v5, 0x960

    invoke-direct/range {v0 .. v8}, Lru/stalker/soc/ArenaHud;->killAnn(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IJZZ)V

    goto :goto_b

    :cond_17
    move-object v11, v2

    .line 316
    :goto_b
    iget-object v1, v0, Lru/stalker/soc/ArenaHud;->lastKiller:Ljava/util/Map;

    iget-object v2, v15, Lru/stalker/soc/ArenaHud$Kill;->victim:Ljava/lang/String;

    iget-object v3, v15, Lru/stalker/soc/ArenaHud$Kill;->killer:Ljava/lang/String;

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_c

    :cond_18
    move-object v11, v2

    .line 318
    :goto_c
    iget-object v1, v0, Lru/stalker/soc/ArenaHud;->myName:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_1d

    iget-object v1, v0, Lru/stalker/soc/ArenaHud;->myName:Ljava/lang/String;

    iget-object v2, v15, Lru/stalker/soc/ArenaHud$Kill;->victim:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1d

    .line 319
    iget v1, v15, Lru/stalker/soc/ArenaHud$Kill;->flags:I

    if-ne v1, v14, :cond_19

    const-string v2, "\u0432\u044b\u0431\u0440\u043e\u0441"

    goto :goto_e

    :cond_19
    iget v1, v15, Lru/stalker/soc/ArenaHud$Kill;->flags:I

    if-eq v1, v10, :cond_1b

    iget-object v1, v15, Lru/stalker/soc/ArenaHud$Kill;->killer:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1a

    goto :goto_d

    :cond_1a
    iget-object v2, v15, Lru/stalker/soc/ArenaHud$Kill;->killer:Ljava/lang/String;

    goto :goto_e

    :cond_1b
    :goto_d
    move-object v2, v11

    :goto_e
    iput-object v2, v0, Lru/stalker/soc/ArenaHud;->killedBy:Ljava/lang/String;

    .line 320
    iget v1, v15, Lru/stalker/soc/ArenaHud$Kill;->flags:I

    if-nez v1, :cond_1c

    iget-object v9, v15, Lru/stalker/soc/ArenaHud$Kill;->weapon:Ljava/lang/String;

    :cond_1c
    iput-object v9, v0, Lru/stalker/soc/ArenaHud;->killedWith:Ljava/lang/String;

    .line 321
    iget v1, v15, Lru/stalker/soc/ArenaHud$Kill;->kt:I

    iput v1, v0, Lru/stalker/soc/ArenaHud;->killedByTeam:I

    .line 323
    :cond_1d
    iget-object v1, v0, Lru/stalker/soc/ArenaHud;->myName:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_31

    iget-object v1, v0, Lru/stalker/soc/ArenaHud;->myName:Ljava/lang/String;

    iget-object v2, v15, Lru/stalker/soc/ArenaHud$Kill;->killer:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_31

    iget-boolean v1, v15, Lru/stalker/soc/ArenaHud$Kill;->hs:Z

    if-eqz v1, :cond_31

    iget v1, v15, Lru/stalker/soc/ArenaHud$Kill;->flags:I

    if-nez v1, :cond_31

    .line 324
    iget-object v3, v15, Lru/stalker/soc/ArenaHud$Kill;->victim:Ljava/lang/String;

    const/4 v7, 0x0

    const/4 v8, 0x1

    const-string v1, "headshot"

    const-string v2, "\u0412 \u0413\u041e\u041b\u041e\u0412\u0423"

    const v4, -0x5f00a4

    const-wide/16 v5, 0x514

    invoke-direct/range {v0 .. v8}, Lru/stalker/soc/ArenaHud;->killAnn(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IJZZ)V

    return-void

    .line 360
    :pswitch_6
    invoke-static {v1, v14}, Lru/stalker/soc/ArenaHud;->i([Ljava/lang/String;I)I

    move-result v1

    .line 361
    invoke-direct {v0, v1}, Lru/stalker/soc/ArenaHud;->pointTitle(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u00b7 \u043e\u0447\u043a\u0438 \u0432\u0442\u0440\u043e\u0435"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-wide/16 v5, 0xa28

    const/4 v7, 0x1

    const-string v1, "hot"

    const-string v2, "\u0413\u041e\u0420\u042f\u0427\u0410\u042f \u0422\u041e\u0427\u041a\u0410"

    const v4, -0x7200c4

    invoke-direct/range {v0 .. v7}, Lru/stalker/soc/ArenaHud;->ann(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IJZ)V

    return-void

    .line 342
    :pswitch_7
    invoke-static {v1, v14}, Lru/stalker/soc/ArenaHud;->i([Ljava/lang/String;I)I

    move-result v2

    invoke-static {v1, v12}, Lru/stalker/soc/ArenaHud;->i([Ljava/lang/String;I)I

    move-result v1

    .line 343
    iget v3, v0, Lru/stalker/soc/ArenaHud;->myTeam:I

    if-ne v1, v3, :cond_1e

    goto :goto_f

    :cond_1e
    move v10, v13

    :goto_f
    if-eqz v10, :cond_1f

    .line 344
    const-string v3, "capture"

    goto :goto_10

    :cond_1f
    const-string v3, "lost"

    :goto_10
    invoke-direct {v0, v2}, Lru/stalker/soc/ArenaHud;->pointTitle(I)Ljava/lang/String;

    move-result-object v2

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v4}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    if-eqz v10, :cond_20

    .line 345
    const-string v4, "\u0432\u0430\u0448 \u043a\u043b\u0430\u043d \u0432\u0437\u044f\u043b \u0442\u043e\u0447\u043a\u0443"

    goto :goto_11

    :cond_20
    invoke-direct {v0, v1}, Lru/stalker/soc/ArenaHud;->team(I)Ljava/lang/String;

    move-result-object v4

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " \u0432\u0437\u044f\u043b\u0438 \u0442\u043e\u0447\u043a\u0443"

    invoke-virtual {v5, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    :goto_11
    invoke-direct {v0, v1}, Lru/stalker/soc/ArenaHud;->color(I)I

    move-result v1

    const-wide/16 v5, 0x7d0

    const/4 v7, 0x0

    move-object/from16 v16, v4

    move v4, v1

    move-object v1, v3

    move-object/from16 v3, v16

    .line 344
    invoke-direct/range {v0 .. v7}, Lru/stalker/soc/ArenaHud;->ann(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IJZ)V

    return-void

    .line 328
    :pswitch_8
    array-length v2, v1

    if-le v2, v14, :cond_21

    aget-object v2, v1, v14

    goto :goto_12

    :cond_21
    move-object v2, v9

    :goto_12
    array-length v3, v1

    if-le v3, v12, :cond_22

    aget-object v9, v1, v12

    .line 329
    :cond_22
    invoke-static {v1, v7}, Lru/stalker/soc/ArenaHud;->i([Ljava/lang/String;I)I

    move-result v1

    .line 330
    iget-object v3, v0, Lru/stalker/soc/ArenaHud;->myName:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_23

    iget-object v3, v0, Lru/stalker/soc/ArenaHud;->myName:Ljava/lang/String;

    invoke-virtual {v9, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_23

    move v3, v8

    move v8, v10

    goto :goto_13

    :cond_23
    move v3, v8

    move v8, v13

    .line 331
    :goto_13
    const-string v4, "first"

    invoke-virtual {v4, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    const-string v5, " \u00b7 "

    const-string v7, "\u0432\u044b"

    if-eqz v4, :cond_25

    if-eqz v8, :cond_24

    move-object v9, v7

    :cond_24
    invoke-direct {v0, v1}, Lru/stalker/soc/ArenaHud;->team(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v1}, Lru/stalker/soc/ArenaHud;->color(I)I

    move-result v4

    const-wide/16 v5, 0xa28

    const/4 v7, 0x1

    const-string v1, "first_blood"

    const-string v2, "\u041f\u0415\u0420\u0412\u0410\u042f \u041a\u0420\u041e\u0412\u042c"

    invoke-direct/range {v0 .. v8}, Lru/stalker/soc/ArenaHud;->killAnn(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IJZZ)V

    return-void

    .line 332
    :cond_25
    const-string v4, "streak"

    invoke-virtual {v2, v4}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_31

    .line 334
    :try_start_0
    invoke-virtual {v2, v6}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v2
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_14

    :catch_0
    move v2, v13

    :goto_14
    const/16 v4, 0xc

    const/16 v6, 0x14

    if-lt v2, v6, :cond_26

    .line 335
    const-string v12, "streak20"

    goto :goto_15

    :cond_26
    if-lt v2, v4, :cond_27

    const-string v12, "streak12"

    goto :goto_15

    :cond_27
    if-lt v2, v3, :cond_28

    const-string v12, "streak8"

    goto :goto_15

    :cond_28
    if-lt v2, v11, :cond_29

    const-string v12, "streak5"

    goto :goto_15

    :cond_29
    const-string v12, "streak3"

    :goto_15
    if-lt v2, v6, :cond_2a

    .line 336
    const-string v4, "\u041b\u0415\u0413\u0415\u041d\u0414\u0410 \u0417\u041e\u041d\u042b"

    goto :goto_16

    :cond_2a
    if-lt v2, v4, :cond_2b

    const-string v4, "\u041d\u0415\u0423\u0414\u0415\u0420\u0416\u0418\u041c"

    goto :goto_16

    :cond_2b
    if-lt v2, v3, :cond_2c

    const-string v4, "\u0413\u0420\u041e\u0417\u0410 \u0417\u041e\u041d\u042b"

    goto :goto_16

    :cond_2c
    if-lt v2, v11, :cond_2d

    const-string v4, "\u041e\u0425\u041e\u0422\u041d\u0418\u041a"

    goto :goto_16

    :cond_2d
    const-string v4, "\u0421\u0415\u0420\u0418\u042f"

    .line 337
    :goto_16
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, "  \u00d7"

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    if-eqz v8, :cond_2e

    move-object v9, v7

    :cond_2e
    invoke-direct {v0, v1}, Lru/stalker/soc/ArenaHud;->team(I)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    invoke-direct {v0, v1}, Lru/stalker/soc/ArenaHud;->color(I)I

    move-result v1

    if-nez v8, :cond_30

    if-lt v2, v3, :cond_2f

    goto :goto_17

    :cond_2f
    move v7, v13

    goto :goto_18

    :cond_30
    :goto_17
    move v7, v10

    :goto_18
    move-object v3, v5

    const-wide/16 v5, 0x960

    move-object v2, v4

    move v4, v1

    move-object v1, v12

    invoke-direct/range {v0 .. v8}, Lru/stalker/soc/ArenaHud;->killAnn(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IJZZ)V

    :cond_31
    :goto_19
    return-void

    .line 365
    :pswitch_9
    invoke-direct {v0, v10}, Lru/stalker/soc/ArenaHud;->team(I)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, " \u2014 \u0448\u0442\u0443\u0440\u043c \u0443\u0434\u0430\u043b\u0441\u044f"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-direct {v0, v10}, Lru/stalker/soc/ArenaHud;->color(I)I

    move-result v4

    const-wide/16 v5, 0xc80

    const/4 v7, 0x1

    const-string v1, "stormed"

    const-string v2, "\u0412\u0421\u0415 \u0422\u041e\u0427\u041a\u0418 \u0412\u0417\u042f\u0422\u042b"

    invoke-direct/range {v0 .. v7}, Lru/stalker/soc/ArenaHud;->ann(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IJZ)V

    return-void

    :sswitch_data_0
    .sparse-switch
        -0x704f90b8 -> :sswitch_9
        0x179e1 -> :sswitch_8
        0x17fd2 -> :sswitch_7
        0x1944d -> :sswitch_6
        0x323b5e -> :sswitch_5
        0x338a96 -> :sswitch_4
        0x338af3 -> :sswitch_3
        0x379286 -> :sswitch_2
        0x3792f9 -> :sswitch_1
        0x67ab18e -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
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

    .line 177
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

.method private fit(Ljava/lang/String;FFZ)Ljava/lang/String;
    .locals 2

    .line 460
    iget-object v0, p0, Lru/stalker/soc/ArenaHud;->tp:Landroid/graphics/Paint;

    if-eqz p4, :cond_0

    sget-object p4, Lru/stalker/soc/SocialArt;->COND:Landroid/graphics/Typeface;

    goto :goto_0

    :cond_0
    sget-object p4, Lru/stalker/soc/SocialArt;->COND_REG:Landroid/graphics/Typeface;

    :goto_0
    invoke-virtual {v0, p4}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 461
    iget-object p4, p0, Lru/stalker/soc/ArenaHud;->tp:Landroid/graphics/Paint;

    invoke-direct {p0, p2}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result p2

    invoke-virtual {p4, p2}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 462
    iget-object p2, p0, Lru/stalker/soc/ArenaHud;->tp:Landroid/graphics/Paint;

    const/4 p4, 0x0

    invoke-virtual {p2, p4}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 463
    iget-object p2, p0, Lru/stalker/soc/ArenaHud;->tp:Landroid/graphics/Paint;

    invoke-virtual {p2, p1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p2

    cmpg-float p2, p2, p3

    if-gtz p2, :cond_1

    return-object p1

    .line 465
    :cond_1
    :goto_1
    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    const-string p4, "\u2026"

    const/4 v0, 0x1

    if-le p2, v0, :cond_2

    iget-object p2, p0, Lru/stalker/soc/ArenaHud;->tp:Landroid/graphics/Paint;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {p2, v1}, Landroid/graphics/Paint;->measureText(Ljava/lang/String;)F

    move-result p2

    cmpl-float p2, p2, p3

    if-lez p2, :cond_2

    invoke-virtual {p1}, Ljava/lang/String;->length()I

    move-result p2

    sub-int/2addr p2, v0

    const/4 p4, 0x0

    invoke-virtual {p1, p4, p2}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    .line 466
    :cond_2
    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private free(Landroid/graphics/RectF;)Z
    .locals 2

    .line 389
    iget-object v0, p0, Lru/stalker/soc/ArenaHud;->busy:Ljava/util/List;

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

    const/4 p1, 0x0

    return p1

    :cond_1
    const/4 p1, 0x1

    return p1
.end method

.method private static i([Ljava/lang/String;I)I
    .locals 2

    const/4 v0, 0x0

    .line 173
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

.method private killAnn(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IJZZ)V
    .locals 2

    .line 286
    iget v0, p0, Lru/stalker/soc/ArenaHud;->notices:I

    const/4 v1, 0x1

    if-ne v0, v1, :cond_0

    .line 287
    invoke-direct/range {p0 .. p7}, Lru/stalker/soc/ArenaHud;->ann(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IJZ)V

    return-void

    :cond_0
    if-nez v0, :cond_1

    if-eqz p8, :cond_1

    const-wide/16 p7, 0x578

    .line 289
    invoke-static {p5, p6, p7, p8}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p6

    const/4 p8, 0x0

    move p5, p4

    move-object p4, p3

    move-object p3, p2

    move-object p2, p1

    move-object p1, p0

    invoke-direct/range {p1 .. p8}, Lru/stalker/soc/ArenaHud;->ann(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;IJZ)V

    :cond_1
    return-void
.end method

.method private layoutBoard(I)V
    .locals 13

    const/high16 v0, 0x440c0000    # 560.0f

    .line 417
    invoke-direct {p0, v0}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v0

    int-to-float p1, p1

    const/high16 v1, 0x3f000000    # 0.5f

    mul-float/2addr v1, p1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/high16 v1, 0x43700000    # 240.0f

    invoke-direct {p0, v1}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v1

    const/high16 v2, 0x42380000    # 46.0f

    invoke-direct {p0, v2}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v2

    const/high16 v3, 0x40a00000    # 5.0f

    invoke-direct {p0, v3}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v3

    const/4 v4, 0x0

    :goto_0
    const/4 v5, 0x3

    const/high16 v6, 0x40000000    # 2.0f

    if-ge v4, v5, :cond_5

    int-to-float v5, v4

    const/high16 v7, 0x41d00000    # 26.0f

    .line 419
    invoke-direct {p0, v7}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v7

    mul-float/2addr v5, v7

    add-float/2addr v5, v3

    .line 421
    iget-object v7, p0, Lru/stalker/soc/ArenaHud;->busy:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    const/4 v8, 0x0

    move v9, p1

    :cond_0
    :goto_1
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_3

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Landroid/graphics/RectF;

    .line 422
    iget v11, v10, Landroid/graphics/RectF;->bottom:F

    cmpg-float v11, v11, v5

    if-ltz v11, :cond_0

    iget v11, v10, Landroid/graphics/RectF;->top:F

    add-float v12, v5, v2

    cmpl-float v11, v11, v12

    if-lez v11, :cond_1

    goto :goto_1

    .line 423
    :cond_1
    invoke-virtual {v10}, Landroid/graphics/RectF;->centerX()F

    move-result v11

    div-float v12, p1, v6

    cmpg-float v11, v11, v12

    if-gez v11, :cond_2

    iget v10, v10, Landroid/graphics/RectF;->right:F

    invoke-static {v8, v10}, Ljava/lang/Math;->max(FF)F

    move-result v8

    goto :goto_1

    .line 424
    :cond_2
    iget v10, v10, Landroid/graphics/RectF;->left:F

    invoke-static {v9, v10}, Ljava/lang/Math;->min(FF)F

    move-result v9

    goto :goto_1

    :cond_3
    sub-float v7, v9, v8

    const/high16 v10, 0x41400000    # 12.0f

    .line 426
    invoke-direct {p0, v10}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v10

    sub-float/2addr v7, v10

    cmpl-float v10, v7, v1

    if-ltz v10, :cond_4

    .line 428
    invoke-static {v0, v7}, Ljava/lang/Math;->min(FF)F

    move-result v0

    const/high16 v1, 0x40c00000    # 6.0f

    .line 429
    invoke-direct {p0, v1}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v3

    add-float/2addr v8, v3

    div-float/2addr v0, v6

    add-float/2addr v8, v0

    invoke-direct {p0, v1}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v1

    sub-float/2addr v9, v1

    sub-float/2addr v9, v0

    div-float/2addr p1, v6

    invoke-static {v9, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {v8, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 430
    iget-object v1, p0, Lru/stalker/soc/ArenaHud;->board:Landroid/graphics/RectF;

    sub-float v3, p1, v0

    add-float/2addr p1, v0

    add-float/2addr v2, v5

    invoke-virtual {v1, v3, v5, p1, v2}, Landroid/graphics/RectF;->set(FFFF)V

    return-void

    :cond_4
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 434
    :cond_5
    iget-object v0, p0, Lru/stalker/soc/ArenaHud;->board:Landroid/graphics/RectF;

    div-float/2addr p1, v6

    div-float/2addr v1, v6

    sub-float v4, p1, v1

    add-float/2addr p1, v1

    add-float/2addr v2, v3

    invoke-virtual {v0, v4, v3, p1, v2}, Landroid/graphics/RectF;->set(FFFF)V

    return-void
.end method

.method private layoutBusy(II)V
    .locals 9

    .line 402
    iget-object v0, p0, Lru/stalker/soc/ArenaHud;->busy:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 404
    :try_start_0
    iget-object v0, p0, Lru/stalker/soc/ArenaHud;->engine:Lru/stalker/soc/ArenaHud$Engine;

    invoke-interface {v0}, Lru/stalker/soc/ArenaHud$Engine;->occupied()Ljava/util/List;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 405
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Landroid/graphics/RectF;

    iget-object v2, p0, Lru/stalker/soc/ArenaHud;->busy:Ljava/util/List;

    new-instance v3, Landroid/graphics/RectF;

    iget v4, v1, Landroid/graphics/RectF;->left:F

    const/high16 v5, 0x40800000    # 4.0f

    invoke-direct {p0, v5}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v6

    sub-float/2addr v4, v6

    iget v6, v1, Landroid/graphics/RectF;->top:F

    invoke-direct {p0, v5}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v7

    sub-float/2addr v6, v7

    iget v7, v1, Landroid/graphics/RectF;->right:F

    invoke-direct {p0, v5}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v8

    add-float/2addr v7, v8

    iget v1, v1, Landroid/graphics/RectF;->bottom:F

    invoke-direct {p0, v5}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v5

    add-float/2addr v1, v5

    invoke-direct {v3, v4, v6, v7, v1}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_0

    .line 407
    :catchall_0
    :cond_0
    invoke-static {p1, p2}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v0, v0

    .line 408
    iget-object v1, p0, Lru/stalker/soc/ArenaHud;->busy:Ljava/util/List;

    new-instance v2, Landroid/graphics/RectF;

    const v3, 0x3eb851ec    # 0.36f

    mul-float/2addr v3, v0

    const/4 v4, 0x0

    invoke-direct {v2, v4, v4, v3, v3}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 409
    iget-object v1, p0, Lru/stalker/soc/ArenaHud;->busy:Ljava/util/List;

    new-instance v2, Landroid/graphics/RectF;

    int-to-float p1, p1

    const v5, 0x3e23d70a    # 0.16f

    mul-float/2addr v5, v0

    sub-float v5, p1, v5

    const v6, 0x3d8f5c29    # 0.07f

    mul-float/2addr v6, v0

    invoke-direct {v2, v5, v4, p1, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 410
    iget-object v1, p0, Lru/stalker/soc/ArenaHud;->busy:Ljava/util/List;

    new-instance v2, Landroid/graphics/RectF;

    sub-float v3, p1, v3

    int-to-float p2, p2

    const v4, 0x3e4ccccd    # 0.2f

    mul-float/2addr v0, v4

    sub-float v0, p2, v0

    invoke-direct {v2, v3, v0, p1, p2}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-interface {v1, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    return-void
.end method

.method private overlap(Landroid/graphics/RectF;)F
    .locals 5

    .line 395
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    .line 396
    iget-object v1, p0, Lru/stalker/soc/ArenaHud;->busy:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    const/4 v2, 0x0

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Landroid/graphics/RectF;

    invoke-virtual {v0, p1, v3}, Landroid/graphics/RectF;->setIntersect(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    move-result v3

    if-eqz v3, :cond_0

    invoke-virtual {v0}, Landroid/graphics/RectF;->width()F

    move-result v3

    invoke-virtual {v0}, Landroid/graphics/RectF;->height()F

    move-result v4

    mul-float/2addr v3, v4

    add-float/2addr v2, v3

    goto :goto_0

    :cond_1
    return v2
.end method

.method private paintColor(I)Landroid/graphics/Paint;
    .locals 1

    .line 478
    iget-object v0, p0, Lru/stalker/soc/ArenaHud;->solid:Landroid/graphics/Paint;

    invoke-virtual {v0, p1}, Landroid/graphics/Paint;->setColor(I)V

    .line 479
    iget-object p1, p0, Lru/stalker/soc/ArenaHud;->solid:Landroid/graphics/Paint;

    return-object p1
.end method

.method private parse(Ljava/lang/String;)V
    .locals 16

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    if-eqz v1, :cond_16

    .line 181
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto/16 :goto_b

    .line 183
    :cond_0
    const-string v2, "\n"

    invoke-virtual {v1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    move v5, v4

    :goto_0
    if-ge v4, v2, :cond_15

    aget-object v6, v1, v4

    .line 184
    const-string v7, "\\|"

    const/4 v8, -0x1

    invoke-virtual {v6, v7, v8}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v6

    .line 185
    array-length v7, v6

    if-nez v7, :cond_1

    move v7, v3

    goto/16 :goto_a

    .line 186
    :cond_1
    aget-object v7, v6, v3

    invoke-virtual {v7}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v7}, Ljava/lang/String;->hashCode()I

    move-result v9

    const/4 v10, 0x2

    const/4 v11, 0x1

    sparse-switch v9, :sswitch_data_0

    goto :goto_1

    :sswitch_0
    const-string v9, "P"

    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_2

    goto :goto_1

    :cond_2
    move v8, v10

    goto :goto_1

    :sswitch_1
    const-string v9, "E"

    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_3

    goto :goto_1

    :cond_3
    move v8, v11

    goto :goto_1

    :sswitch_2
    const-string v9, "A"

    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_4

    goto :goto_1

    :cond_4
    move v8, v3

    :goto_1
    const/4 v12, 0x7

    const/4 v13, 0x6

    const/4 v14, 0x4

    const/4 v15, 0x3

    const/4 v3, 0x5

    const/16 v7, 0x8

    packed-switch v8, :pswitch_data_0

    :goto_2
    goto/16 :goto_5

    .line 213
    :pswitch_0
    invoke-static {v6, v11}, Lru/stalker/soc/ArenaHud;->i([Ljava/lang/String;I)I

    move-result v8

    if-ltz v8, :cond_9

    if-lt v8, v7, :cond_5

    goto :goto_2

    .line 215
    :cond_5
    iget-object v9, v0, Lru/stalker/soc/ArenaHud;->owner:[I

    invoke-static {v6, v10}, Lru/stalker/soc/ArenaHud;->i([Ljava/lang/String;I)I

    move-result v10

    aput v10, v9, v8

    .line 216
    iget-object v9, v0, Lru/stalker/soc/ArenaHud;->prog:[I

    invoke-static {v6, v15}, Lru/stalker/soc/ArenaHud;->i([Ljava/lang/String;I)I

    move-result v10

    aput v10, v9, v8

    .line 217
    iget-object v9, v0, Lru/stalker/soc/ArenaHud;->n1:[I

    invoke-static {v6, v14}, Lru/stalker/soc/ArenaHud;->i([Ljava/lang/String;I)I

    move-result v10

    aput v10, v9, v8

    .line 218
    iget-object v9, v0, Lru/stalker/soc/ArenaHud;->n2:[I

    invoke-static {v6, v3}, Lru/stalker/soc/ArenaHud;->i([Ljava/lang/String;I)I

    move-result v3

    aput v3, v9, v8

    .line 219
    iget-object v3, v0, Lru/stalker/soc/ArenaHud;->sx:[F

    invoke-static {v6, v13}, Lru/stalker/soc/ArenaHud;->f([Ljava/lang/String;I)F

    move-result v9

    aput v9, v3, v8

    .line 220
    iget-object v3, v0, Lru/stalker/soc/ArenaHud;->sy:[F

    invoke-static {v6, v12}, Lru/stalker/soc/ArenaHud;->f([Ljava/lang/String;I)F

    move-result v9

    aput v9, v3, v8

    .line 221
    iget-object v3, v0, Lru/stalker/soc/ArenaHud;->vis:[Z

    invoke-static {v6, v7}, Lru/stalker/soc/ArenaHud;->i([Ljava/lang/String;I)I

    move-result v7

    if-ne v7, v11, :cond_6

    move v7, v11

    goto :goto_3

    :cond_6
    const/4 v7, 0x0

    :goto_3
    aput-boolean v7, v3, v8

    .line 222
    iget-object v3, v0, Lru/stalker/soc/ArenaHud;->dist:[F

    const/16 v7, 0x9

    invoke-static {v6, v7}, Lru/stalker/soc/ArenaHud;->f([Ljava/lang/String;I)F

    move-result v7

    aput v7, v3, v8

    .line 223
    iget-object v3, v0, Lru/stalker/soc/ArenaHud;->here:[I

    const/16 v7, 0xa

    invoke-static {v6, v7}, Lru/stalker/soc/ArenaHud;->i([Ljava/lang/String;I)I

    move-result v7

    aput v7, v3, v8

    .line 224
    iget-object v3, v0, Lru/stalker/soc/ArenaHud;->active:[Z

    array-length v7, v6

    const/16 v9, 0xb

    if-le v7, v9, :cond_8

    invoke-static {v6, v9}, Lru/stalker/soc/ArenaHud;->i([Ljava/lang/String;I)I

    move-result v6

    if-ne v6, v11, :cond_7

    goto :goto_4

    :cond_7
    const/4 v11, 0x0

    :cond_8
    :goto_4
    aput-boolean v11, v3, v8

    add-int/lit8 v8, v8, 0x1

    .line 225
    invoke-static {v5, v8}, Ljava/lang/Math;->max(II)I

    move-result v5

    :cond_9
    :goto_5
    const/4 v7, 0x0

    goto/16 :goto_a

    .line 229
    :pswitch_1
    invoke-direct {v0, v6}, Lru/stalker/soc/ArenaHud;->event([Ljava/lang/String;)V

    goto :goto_5

    .line 188
    :pswitch_2
    array-length v8, v6

    const-string v9, ""

    if-le v8, v11, :cond_a

    aget-object v8, v6, v11

    goto :goto_6

    :cond_a
    move-object v8, v9

    :goto_6
    const-string v11, "1"

    invoke-virtual {v11, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    iput-boolean v8, v0, Lru/stalker/soc/ArenaHud;->have:Z

    .line 189
    array-length v8, v6

    if-le v8, v10, :cond_b

    aget-object v9, v6, v10

    :cond_b
    const-string v8, "tdm"

    invoke-virtual {v8, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    iput-boolean v8, v0, Lru/stalker/soc/ArenaHud;->tdm:Z

    .line 190
    invoke-static {v6, v15}, Lru/stalker/soc/ArenaHud;->i([Ljava/lang/String;I)I

    move-result v8

    iput v8, v0, Lru/stalker/soc/ArenaHud;->myTeam:I

    .line 191
    invoke-static {v6, v14}, Lru/stalker/soc/ArenaHud;->i([Ljava/lang/String;I)I

    move-result v8

    iput v8, v0, Lru/stalker/soc/ArenaHud;->s1:I

    .line 192
    invoke-static {v6, v3}, Lru/stalker/soc/ArenaHud;->i([Ljava/lang/String;I)I

    move-result v3

    iput v3, v0, Lru/stalker/soc/ArenaHud;->s2:I

    .line 193
    invoke-static {v6, v13}, Lru/stalker/soc/ArenaHud;->i([Ljava/lang/String;I)I

    move-result v3

    iput v3, v0, Lru/stalker/soc/ArenaHud;->limit:I

    .line 194
    invoke-static {v6, v12}, Lru/stalker/soc/ArenaHud;->i([Ljava/lang/String;I)I

    move-result v3

    iput v3, v0, Lru/stalker/soc/ArenaHud;->timeLimit:I

    .line 195
    invoke-static {v6, v7}, Lru/stalker/soc/ArenaHud;->i([Ljava/lang/String;I)I

    move-result v3

    add-int/lit8 v7, v3, 0x5

    .line 196
    iget v8, v0, Lru/stalker/soc/ArenaHud;->round:I

    if-ge v7, v8, :cond_c

    const/4 v7, 0x0

    iput-boolean v7, v0, Lru/stalker/soc/ArenaHud;->ended:Z

    iget-object v8, v0, Lru/stalker/soc/ArenaHud;->lastKiller:Ljava/util/Map;

    invoke-interface {v8}, Ljava/util/Map;->clear()V

    goto :goto_7

    :cond_c
    const/4 v7, 0x0

    .line 197
    :goto_7
    iget v8, v0, Lru/stalker/soc/ArenaHud;->round:I

    if-eq v3, v8, :cond_d

    iput v3, v0, Lru/stalker/soc/ArenaHud;->round:I

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v8

    iput-wide v8, v0, Lru/stalker/soc/ArenaHud;->roundAt:J

    :cond_d
    const/16 v3, 0x9

    .line 198
    invoke-static {v6, v3}, Lru/stalker/soc/ArenaHud;->i([Ljava/lang/String;I)I

    move-result v3

    if-ne v3, v10, :cond_e

    .line 199
    iget v8, v0, Lru/stalker/soc/ArenaHud;->phase:I

    if-eq v8, v10, :cond_e

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v8

    iput-wide v8, v0, Lru/stalker/soc/ArenaHud;->waveAt:J

    .line 200
    :cond_e
    iput v3, v0, Lru/stalker/soc/ArenaHud;->phase:I

    const/16 v3, 0xa

    .line 201
    invoke-static {v6, v3}, Lru/stalker/soc/ArenaHud;->i([Ljava/lang/String;I)I

    move-result v3

    iput v3, v0, Lru/stalker/soc/ArenaHud;->left:I

    const/16 v9, 0xb

    .line 202
    invoke-static {v6, v9}, Lru/stalker/soc/ArenaHud;->i([Ljava/lang/String;I)I

    move-result v3

    const/4 v8, 0x1

    if-ne v3, v8, :cond_f

    move v3, v8

    goto :goto_8

    :cond_f
    move v3, v7

    :goto_8
    iput-boolean v3, v0, Lru/stalker/soc/ArenaHud;->safe:Z

    const/16 v3, 0xc

    .line 203
    invoke-static {v6, v3}, Lru/stalker/soc/ArenaHud;->i([Ljava/lang/String;I)I

    move-result v3

    if-ne v3, v8, :cond_10

    move v11, v8

    goto :goto_9

    :cond_10
    move v11, v7

    :goto_9
    iput-boolean v11, v0, Lru/stalker/soc/ArenaHud;->alive:Z

    .line 204
    array-length v3, v6

    const/16 v8, 0xd

    if-le v3, v8, :cond_11

    aget-object v3, v6, v8

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_11

    aget-object v3, v6, v8

    iput-object v3, v0, Lru/stalker/soc/ArenaHud;->variant:Ljava/lang/String;

    .line 205
    :cond_11
    array-length v3, v6

    const/16 v8, 0xe

    if-le v3, v8, :cond_12

    aget-object v3, v6, v8

    iput-object v3, v0, Lru/stalker/soc/ArenaHud;->myName:Ljava/lang/String;

    .line 206
    :cond_12
    iget-boolean v3, v0, Lru/stalker/soc/ArenaHud;->wasAlive:Z

    if-eqz v3, :cond_13

    iget-boolean v3, v0, Lru/stalker/soc/ArenaHud;->alive:Z

    if-nez v3, :cond_13

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v8

    iput-wide v8, v0, Lru/stalker/soc/ArenaHud;->deadAt:J

    .line 207
    :cond_13
    iget-boolean v3, v0, Lru/stalker/soc/ArenaHud;->alive:Z

    if-eqz v3, :cond_14

    const/4 v6, 0x0

    iput-object v6, v0, Lru/stalker/soc/ArenaHud;->killedBy:Ljava/lang/String;

    .line 208
    :cond_14
    iput-boolean v3, v0, Lru/stalker/soc/ArenaHud;->wasAlive:Z

    .line 209
    invoke-direct {v0}, Lru/stalker/soc/ArenaHud;->checkEnd()V

    :goto_a
    add-int/lit8 v4, v4, 0x1

    move v3, v7

    goto/16 :goto_0

    :cond_15
    if-lez v5, :cond_16

    .line 233
    iput v5, v0, Lru/stalker/soc/ArenaHud;->nPts:I

    :cond_16
    :goto_b
    return-void

    nop

    :sswitch_data_0
    .sparse-switch
        0x41 -> :sswitch_2
        0x45 -> :sswitch_1
        0x50 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method

.method private plate(Landroid/graphics/Canvas;Landroid/graphics/RectF;FIF)V
    .locals 9

    .line 501
    iget-object v0, p0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/LinearGradient;

    iget v3, p2, Landroid/graphics/RectF;->top:F

    iget v5, p2, Landroid/graphics/RectF;->bottom:F

    const v2, -0xddfdbd8

    invoke-static {v2, p5}, Lru/stalker/soc/ArenaHud;->alpha(IF)I

    move-result v6

    const v2, -0xdf4f2f1

    invoke-static {v2, p5}, Lru/stalker/soc/ArenaHud;->alpha(IF)I

    move-result v7

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v2, 0x0

    const/4 v4, 0x0

    invoke-direct/range {v1 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 502
    iget-object v0, p0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p3, v0}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 503
    iget-object v0, p0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 504
    iget-object v0, p0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 505
    iget-object v0, p0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-direct {p0, v1}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v2

    invoke-virtual {v0, v2}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 506
    iget-object v0, p0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    const v2, 0x3f0ccccd    # 0.55f

    mul-float/2addr v2, p5

    invoke-static {p4, v2}, Lru/stalker/soc/ArenaHud;->alpha(IF)I

    move-result p4

    invoke-virtual {v0, p4}, Landroid/graphics/Paint;->setColor(I)V

    .line 507
    iget-object p4, p0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p3, p4}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 508
    iget-object p4, p0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    const v0, 0x30ffffff

    invoke-static {v0, p5}, Lru/stalker/soc/ArenaHud;->alpha(IF)I

    move-result p5

    invoke-virtual {p4, p5}, Landroid/graphics/Paint;->setColor(I)V

    .line 509
    iget p4, p2, Landroid/graphics/RectF;->left:F

    add-float v3, p4, p3

    iget p4, p2, Landroid/graphics/RectF;->top:F

    invoke-direct {p0, v1}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result p5

    add-float v4, p4, p5

    iget p4, p2, Landroid/graphics/RectF;->right:F

    sub-float v5, p4, p3

    iget p2, p2, Landroid/graphics/RectF;->top:F

    invoke-direct {p0, v1}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result p3

    add-float v6, p2, p3

    iget-object v7, p0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    move-object v2, p1

    invoke-virtual/range {v2 .. v7}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 510
    iget-object p1, p0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    sget-object p2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    return-void
.end method

.method private pointBadge(Landroid/graphics/Canvas;FFFIJF)V
    .locals 29

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v9, p5

    move-wide/from16 v10, p6

    .line 628
    iget-object v2, v0, Lru/stalker/soc/ArenaHud;->owner:[I

    aget v12, v2, v9

    .line 629
    iget-object v2, v0, Lru/stalker/soc/ArenaHud;->n1:[I

    aget v2, v2, v9

    if-lez v2, :cond_0

    iget-object v2, v0, Lru/stalker/soc/ArenaHud;->n2:[I

    aget v2, v2, v9

    if-lez v2, :cond_0

    const/4 v15, 0x1

    goto :goto_0

    :cond_0
    const/4 v15, 0x0

    :goto_0
    iget-object v2, v0, Lru/stalker/soc/ArenaHud;->active:[Z

    aget-boolean v16, v2, v9

    const-string v2, "lihoradka"

    iget-object v3, v0, Lru/stalker/soc/ArenaHud;->variant:Ljava/lang/String;

    invoke-virtual {v2, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    iget-object v2, v0, Lru/stalker/soc/ArenaHud;->active:[Z

    aget-boolean v2, v2, v9

    if-eqz v2, :cond_1

    const/16 v17, 0x1

    goto :goto_1

    :cond_1
    const/16 v17, 0x0

    :goto_1
    const v18, 0x3ec28f5c    # 0.38f

    if-nez v16, :cond_2

    mul-float v2, p8, v18

    goto :goto_2

    :cond_2
    move/from16 v2, p8

    .line 631
    :goto_2
    invoke-direct {v0, v12}, Lru/stalker/soc/ArenaHud;->color(I)I

    move-result v3

    const/high16 v5, 0x40400000    # 3.0f

    if-eqz v17, :cond_3

    const/high16 v6, 0x40c00000    # 6.0f

    .line 633
    invoke-direct {v0, v6}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v6

    add-float v6, p4, v6

    invoke-direct {v0, v5}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v7

    long-to-double v4, v10

    const-wide v19, 0x406b800000000000L    # 220.0

    div-double v4, v4, v19

    invoke-static {v4, v5}, Ljava/lang/Math;->sin(D)D

    move-result-wide v4

    invoke-static {v4, v5}, Ljava/lang/Math;->abs(D)D

    move-result-wide v4

    double-to-float v4, v4

    mul-float/2addr v7, v4

    add-float/2addr v6, v7

    .line 634
    iget-object v4, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    move v5, v2

    new-instance v2, Landroid/graphics/RadialGradient;

    const v7, 0x3fcccccd    # 1.6f

    mul-float/2addr v6, v7

    const v7, 0x3f0ccccd    # 0.55f

    mul-float/2addr v7, v5

    const v8, -0x7c00d6

    invoke-static {v8, v7}, Lru/stalker/soc/ArenaHud;->alpha(IF)I

    move-result v7

    move v8, v5

    move v5, v6

    move v6, v7

    const v7, 0x83ff2a

    move/from16 v20, v8

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v13, v3

    move-object v14, v4

    move/from16 v10, v20

    const/4 v11, 0x0

    const/16 v19, 0x0

    move/from16 v3, p2

    move/from16 v4, p3

    invoke-direct/range {v2 .. v8}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    move v7, v3

    move v8, v4

    invoke-virtual {v14, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 635
    iget-object v2, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v7, v8, v5, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 636
    iget-object v2, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v11}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto :goto_3

    :cond_3
    move/from16 v7, p2

    move/from16 v8, p3

    move v10, v2

    move v13, v3

    const/4 v11, 0x0

    const/16 v19, 0x0

    .line 638
    :goto_3
    iget-object v2, v0, Lru/stalker/soc/ArenaHud;->path:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    move/from16 v2, v19

    :goto_4
    const/4 v3, 0x6

    if-ge v2, v3, :cond_5

    int-to-double v3, v2

    const-wide v5, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v3, v5

    const-wide/high16 v5, 0x4008000000000000L    # 3.0

    div-double/2addr v3, v5

    const-wide v5, 0x3fe0c152382d7365L    # 0.5235987755982988

    add-double/2addr v3, v5

    .line 641
    invoke-static {v3, v4}, Ljava/lang/Math;->cos(D)D

    move-result-wide v5

    double-to-float v5, v5

    mul-float v5, v5, p4

    add-float/2addr v5, v7

    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    double-to-float v3, v3

    mul-float v3, v3, p4

    add-float/2addr v3, v8

    if-nez v2, :cond_4

    .line 642
    iget-object v4, v0, Lru/stalker/soc/ArenaHud;->path:Landroid/graphics/Path;

    invoke-virtual {v4, v5, v3}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_5

    .line 643
    :cond_4
    iget-object v4, v0, Lru/stalker/soc/ArenaHud;->path:Landroid/graphics/Path;

    invoke-virtual {v4, v5, v3}, Landroid/graphics/Path;->lineTo(FF)V

    :goto_5
    add-int/lit8 v2, v2, 0x1

    goto :goto_4

    .line 645
    :cond_5
    iget-object v2, v0, Lru/stalker/soc/ArenaHud;->path:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 646
    iget-object v2, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    new-instance v21, Landroid/graphics/LinearGradient;

    sub-float v23, v8, p4

    add-float v25, v8, p4

    const v3, 0x3f733333    # 0.95f

    if-nez v12, :cond_6

    const v4, -0xc5c0bc

    invoke-static {v4, v10}, Lru/stalker/soc/ArenaHud;->alpha(IF)I

    move-result v4

    goto :goto_6

    :cond_6
    mul-float v4, v10, v3

    invoke-static {v13, v4}, Lru/stalker/soc/ArenaHud;->alpha(IF)I

    move-result v4

    :goto_6
    move/from16 v26, v4

    if-nez v12, :cond_7

    const v3, -0xeae7e6

    .line 647
    invoke-static {v3, v10}, Lru/stalker/soc/ArenaHud;->alpha(IF)I

    move-result v3

    goto :goto_7

    :cond_7
    invoke-static {v13}, Lru/stalker/soc/ArenaHud;->darker(I)I

    move-result v4

    mul-float/2addr v3, v10

    invoke-static {v4, v3}, Lru/stalker/soc/ArenaHud;->alpha(IF)I

    move-result v3

    :goto_7
    move/from16 v27, v3

    sget-object v28, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v22, 0x0

    const/16 v24, 0x0

    invoke-direct/range {v21 .. v28}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v3, v21

    .line 646
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 648
    iget-object v2, v0, Lru/stalker/soc/ArenaHud;->path:Landroid/graphics/Path;

    iget-object v3, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 649
    iget-object v2, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v11}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 650
    iget-object v2, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 651
    iget-object v2, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    const v3, 0x3fb33333    # 1.4f

    invoke-direct {v0, v3}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 652
    iget-object v2, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    if-eqz v15, :cond_8

    const-wide/16 v3, 0xfa

    div-long v3, p6, v3

    const-wide/16 v5, 0x2

    rem-long/2addr v3, v5

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-nez v3, :cond_8

    const v3, -0xb4c2

    :goto_8
    invoke-static {v3, v10}, Lru/stalker/soc/ArenaHud;->alpha(IF)I

    move-result v3

    goto :goto_9

    :cond_8
    if-eqz v12, :cond_9

    iget v3, v0, Lru/stalker/soc/ArenaHud;->myTeam:I

    if-ne v12, v3, :cond_9

    const v3, -0x163b96

    goto :goto_8

    :cond_9
    const v3, -0x22000001

    goto :goto_8

    :goto_9
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 653
    iget-object v2, v0, Lru/stalker/soc/ArenaHud;->path:Landroid/graphics/Path;

    iget-object v3, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 654
    iget-object v2, v0, Lru/stalker/soc/ArenaHud;->prog:[I

    aget v11, v2, v9

    if-eqz v16, :cond_b

    if-eqz v11, :cond_b

    .line 655
    invoke-static {v11}, Ljava/lang/Math;->abs(I)I

    move-result v2

    const/16 v3, 0x64

    if-ge v2, v3, :cond_b

    const/high16 v2, 0x40900000    # 4.5f

    .line 656
    invoke-direct {v0, v2}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v2

    add-float v2, p4, v2

    .line 657
    iget-object v3, v0, Lru/stalker/soc/ArenaHud;->rf:Landroid/graphics/RectF;

    sub-float v4, v7, v2

    sub-float v5, v8, v2

    add-float v6, v7, v2

    add-float/2addr v2, v8

    invoke-virtual {v3, v4, v5, v6, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 658
    iget-object v2, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    const v3, 0x40266666    # 2.6f

    invoke-direct {v0, v3}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 659
    iget-object v2, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    const/high16 v3, 0x66000000

    invoke-static {v3, v10}, Lru/stalker/soc/ArenaHud;->alpha(IF)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 660
    iget-object v2, v0, Lru/stalker/soc/ArenaHud;->rf:Landroid/graphics/RectF;

    const/4 v5, 0x0

    iget-object v6, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    const/4 v3, 0x0

    const/high16 v4, 0x43b40000    # 360.0f

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 661
    iget-object v1, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    if-lez v11, :cond_a

    const/4 v13, 0x1

    goto :goto_a

    :cond_a
    const/4 v13, 0x2

    :goto_a
    invoke-direct {v0, v13}, Lru/stalker/soc/ArenaHud;->color(I)I

    move-result v2

    invoke-static {v2, v10}, Lru/stalker/soc/ArenaHud;->alpha(IF)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 662
    iget-object v2, v0, Lru/stalker/soc/ArenaHud;->rf:Landroid/graphics/RectF;

    invoke-static {v11}, Ljava/lang/Math;->abs(I)I

    move-result v1

    int-to-float v1, v1

    const/high16 v3, 0x43b40000    # 360.0f

    mul-float/2addr v1, v3

    const/high16 v3, 0x42c80000    # 100.0f

    div-float v4, v1, v3

    const/4 v5, 0x0

    iget-object v6, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    const/high16 v3, -0x3d4c0000    # -90.0f

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    .line 664
    :cond_b
    iget-object v1, v0, Lru/stalker/soc/ArenaHud;->p:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 665
    iget-object v1, v0, Lru/stalker/soc/ArenaHud;->names:[[Ljava/lang/String;

    array-length v2, v1

    if-ge v9, v2, :cond_c

    aget-object v1, v1, v9

    aget-object v1, v1, v19

    goto :goto_b

    :cond_c
    add-int/lit16 v1, v9, 0x410

    int-to-char v1, v1

    invoke-static {v1}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object v1

    :goto_b
    move-object v2, v1

    mul-float v18, v18, p4

    add-float v4, v8, v18

    .line 666
    iget v1, v0, Lru/stalker/soc/ArenaHud;->dp:F

    div-float v1, p4, v1

    const v3, 0x3f866666    # 1.05f

    mul-float v5, v1, v3

    const/4 v1, -0x1

    invoke-static {v1, v10}, Lru/stalker/soc/ArenaHud;->alpha(IF)I

    move-result v6

    sget-object v7, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    const/4 v8, 0x1

    move-object/from16 v1, p1

    move/from16 v3, p2

    invoke-direct/range {v0 .. v8}, Lru/stalker/soc/ArenaHud;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;Z)V

    if-eqz v17, :cond_d

    add-float v1, p2, p4

    const/high16 v8, 0x40400000    # 3.0f

    .line 667
    invoke-direct {v0, v8}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v2

    add-float v3, v1, v2

    const/high16 v1, 0x40000000    # 2.0f

    invoke-direct {v0, v1}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result v1

    add-float v4, v23, v1

    const v1, -0x5f00a4

    invoke-static {v1, v10}, Lru/stalker/soc/ArenaHud;->alpha(IF)I

    move-result v6

    sget-object v7, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    const/4 v8, 0x1

    const-string v2, "\u00d73"

    const/high16 v5, 0x41100000    # 9.0f

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v8}, Lru/stalker/soc/ArenaHud;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;Z)V

    :cond_d
    return-void
.end method

.method static pointNames(Ljava/lang/String;)[[Ljava/lang/String;
    .locals 6

    .line 45
    const-string v0, "l02_garbage"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v1, "\u0412"

    const-string v2, "\u0411"

    const-string v3, "\u0410"

    if-eqz v0, :cond_0

    const-string p0, "\u0421\u0435\u0432\u0435\u0440"

    filled-new-array {v3, p0}, [Ljava/lang/String;

    move-result-object p0

    const-string v0, "\u0410\u043d\u0433\u0430\u0440"

    filled-new-array {v2, v0}, [Ljava/lang/String;

    move-result-object v0

    const-string v2, "\u042e\u0433"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    filled-new-array {p0, v0, v1}, [[Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 46
    :cond_0
    const-string v0, "l05_bar"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string p0, "\u0414\u0432\u043e\u0440"

    filled-new-array {v3, p0}, [Ljava/lang/String;

    move-result-object p0

    const-string v0, "\u0411\u0430\u0440"

    filled-new-array {v2, v0}, [Ljava/lang/String;

    move-result-object v0

    const-string v2, "\u0417\u0430\u0441\u0442\u0430\u0432\u0430"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    filled-new-array {p0, v0, v1}, [[Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 47
    :cond_1
    const-string v0, "l03_agroprom"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v4, "\u0417\u0430\u043f\u0430\u0434"

    if-eqz v0, :cond_2

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object p0

    const-string v0, "\u0417\u0430\u0432\u043e\u0434"

    filled-new-array {v2, v0}, [Ljava/lang/String;

    move-result-object v0

    const-string v2, "\u0412\u043e\u0441\u0442\u043e\u043a"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    filled-new-array {p0, v0, v1}, [[Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 48
    :cond_2
    const-string v0, "zaton"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    const-string p0, "\u041e\u0442\u043c\u0435\u043b\u044c"

    filled-new-array {v3, p0}, [Ljava/lang/String;

    move-result-object p0

    const-string v0, "\u0421\u043a\u0430\u0434\u043e\u0432\u0441\u043a"

    filled-new-array {v2, v0}, [Ljava/lang/String;

    move-result-object v0

    const-string v2, "\u0421\u0442\u043e\u044f\u043d\u043a\u0430"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    filled-new-array {p0, v0, v1}, [[Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 49
    :cond_3
    const-string v0, "jupiter"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    const-string v5, "\u0426\u0435\u043d\u0442\u0440"

    if-eqz v0, :cond_4

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object p0

    filled-new-array {v2, v5}, [Ljava/lang/String;

    move-result-object v0

    const-string v2, "\u041a\u0430\u0440\u044c\u0435\u0440"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    filled-new-array {p0, v0, v1}, [[Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 50
    :cond_4
    const-string v0, "pripyat"

    invoke-virtual {v0, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_5

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object p0

    filled-new-array {v2, v5}, [Ljava/lang/String;

    move-result-object v0

    const-string v2, "\u041d\u0430\u0431\u0435\u0440\u0435\u0436\u043d\u0430\u044f"

    filled-new-array {v1, v2}, [Ljava/lang/String;

    move-result-object v1

    filled-new-array {p0, v0, v1}, [[Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 51
    :cond_5
    const-string p0, ""

    filled-new-array {v3, p0}, [Ljava/lang/String;

    move-result-object v0

    filled-new-array {v2, p0}, [Ljava/lang/String;

    move-result-object v2

    filled-new-array {v1, p0}, [Ljava/lang/String;

    move-result-object p0

    filled-new-array {v0, v2, p0}, [[Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private pointTitle(I)Ljava/lang/String;
    .locals 4

    .line 255
    iget-object v0, p0, Lru/stalker/soc/ArenaHud;->names:[[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ge p1, v1, :cond_0

    aget-object p1, v0, p1

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    new-array v0, v0, [Ljava/lang/String;

    add-int/lit16 p1, p1, 0x410

    int-to-char p1, p1

    invoke-static {p1}, Ljava/lang/String;->valueOf(C)Ljava/lang/String;

    move-result-object p1

    aput-object p1, v0, v3

    const-string p1, ""

    aput-object p1, v0, v2

    move-object p1, v0

    .line 256
    :goto_0
    aget-object v0, p1, v2

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_1

    aget-object p1, p1, v3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u0422\u043e\u0447\u043a\u0430 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    :cond_1
    aget-object v0, p1, v3

    aget-object p1, p1, v2

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u00b7 "

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method private team(I)Ljava/lang/String;
    .locals 1

    const/4 v0, 0x1

    if-eq p1, v0, :cond_1

    const/4 v0, 0x2

    if-ne p1, v0, :cond_0

    goto :goto_0

    .line 250
    :cond_0
    const-string p1, "\u2014"

    return-object p1

    :cond_1
    :goto_0
    iget-object v0, p0, Lru/stalker/soc/ArenaHud;->teamName:[Ljava/lang/String;

    aget-object p1, v0, p1

    return-object p1
.end method

.method private text(Landroid/graphics/Canvas;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;Z)V
    .locals 10

    const/4 v9, 0x0

    move-object v0, p0

    move-object v1, p1

    move-object v2, p2

    move v3, p3

    move v4, p4

    move v5, p5

    move/from16 v6, p6

    move-object/from16 v7, p7

    move/from16 v8, p8

    .line 455
    invoke-direct/range {v0 .. v9}, Lru/stalker/soc/ArenaHud;->text(Landroid/graphics/Canvas;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;ZF)V

    return-void
.end method

.method private text(Landroid/graphics/Canvas;Ljava/lang/String;FFFILandroid/graphics/Paint$Align;ZF)V
    .locals 1

    .line 440
    iget-object v0, p0, Lru/stalker/soc/ArenaHud;->tp:Landroid/graphics/Paint;

    if-eqz p8, :cond_0

    sget-object p8, Lru/stalker/soc/SocialArt;->COND:Landroid/graphics/Typeface;

    goto :goto_0

    :cond_0
    sget-object p8, Lru/stalker/soc/SocialArt;->COND_REG:Landroid/graphics/Typeface;

    :goto_0
    invoke-virtual {v0, p8}, Landroid/graphics/Paint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 441
    iget-object p8, p0, Lru/stalker/soc/ArenaHud;->tp:Landroid/graphics/Paint;

    invoke-direct {p0, p5}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result p5

    invoke-virtual {p8, p5}, Landroid/graphics/Paint;->setTextSize(F)V

    .line 442
    iget-object p5, p0, Lru/stalker/soc/ArenaHud;->tp:Landroid/graphics/Paint;

    invoke-virtual {p5, p7}, Landroid/graphics/Paint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 443
    iget-object p5, p0, Lru/stalker/soc/ArenaHud;->tp:Landroid/graphics/Paint;

    invoke-virtual {p5, p9}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    .line 444
    iget-object p5, p0, Lru/stalker/soc/ArenaHud;->tp:Landroid/graphics/Paint;

    sget-object p7, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {p5, p7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 445
    iget-object p5, p0, Lru/stalker/soc/ArenaHud;->tp:Landroid/graphics/Paint;

    const p7, 0x4019999a    # 2.4f

    invoke-direct {p0, p7}, Lru/stalker/soc/ArenaHud;->d(F)F

    move-result p7

    invoke-virtual {p5, p7}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 446
    iget-object p5, p0, Lru/stalker/soc/ArenaHud;->tp:Landroid/graphics/Paint;

    invoke-static {p6}, Landroid/graphics/Color;->alpha(I)I

    move-result p7

    int-to-float p7, p7

    const/high16 p8, 0x3f400000    # 0.75f

    mul-float/2addr p7, p8

    invoke-static {p7}, Ljava/lang/Math;->round(F)I

    move-result p7

    const/4 p8, 0x0

    invoke-static {p7, p8, p8, p8}, Landroid/graphics/Color;->argb(IIII)I

    move-result p7

    invoke-virtual {p5, p7}, Landroid/graphics/Paint;->setColor(I)V

    .line 447
    iget-object p5, p0, Lru/stalker/soc/ArenaHud;->tp:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4, p5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 448
    iget-object p5, p0, Lru/stalker/soc/ArenaHud;->tp:Landroid/graphics/Paint;

    sget-object p7, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {p5, p7}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 449
    iget-object p5, p0, Lru/stalker/soc/ArenaHud;->tp:Landroid/graphics/Paint;

    invoke-virtual {p5, p6}, Landroid/graphics/Paint;->setColor(I)V

    .line 450
    iget-object p5, p0, Lru/stalker/soc/ArenaHud;->tp:Landroid/graphics/Paint;

    invoke-virtual {p1, p2, p3, p4, p5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 451
    iget-object p1, p0, Lru/stalker/soc/ArenaHud;->tp:Landroid/graphics/Paint;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/graphics/Paint;->setLetterSpacing(F)V

    return-void
.end method

.method private variantName()Ljava/lang/String;
    .locals 3

    .line 260
    iget-object v0, p0, Lru/stalker/soc/ArenaHud;->variant:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, -0x1

    sparse-switch v1, :sswitch_data_0

    goto :goto_0

    :sswitch_0
    const-string v1, "lihoradka"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v2, 0x2

    goto :goto_0

    :sswitch_1
    const-string v1, "vybros"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_1

    goto :goto_0

    :cond_1
    const/4 v2, 0x1

    goto :goto_0

    :sswitch_2
    const-string v1, "shturm"

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_2

    goto :goto_0

    :cond_2
    const/4 v2, 0x0

    :goto_0
    packed-switch v2, :pswitch_data_0

    .line 264
    const-string v0, "\u041f\u0415\u0420\u0415\u0414\u0415\u041b"

    return-object v0

    .line 262
    :pswitch_0
    const-string v0, "\u041b\u0418\u0425\u041e\u0420\u0410\u0414\u041a\u0410"

    return-object v0

    .line 263
    :pswitch_1
    const-string v0, "\u041f\u041e\u0421\u041b\u0415\u0414\u041d\u0418\u0419 \u0412\u042b\u0411\u0420\u041e\u0421"

    return-object v0

    .line 261
    :pswitch_2
    const-string v0, "\u0428\u0422\u0423\u0420\u041c"

    return-object v0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x35d2a3af -> :sswitch_2
        -0x2fccc489 -> :sswitch_1
        0x69a04f67 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method


# virtual methods
.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 8

    .line 483
    iget-boolean v0, p0, Lru/stalker/soc/ArenaHud;->have:Z

    if-nez v0, :cond_0

    return-void

    .line 484
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    .line 485
    invoke-virtual {p0}, Lru/stalker/soc/ArenaHud;->getWidth()I

    move-result v3

    invoke-virtual {p0}, Lru/stalker/soc/ArenaHud;->getHeight()I

    move-result v4

    .line 486
    invoke-direct {p0, v3, v4}, Lru/stalker/soc/ArenaHud;->layoutBusy(II)V

    .line 487
    invoke-direct {p0, v3}, Lru/stalker/soc/ArenaHud;->layoutBoard(I)V

    move-object v1, p0

    move-object v2, p1

    .line 488
    invoke-direct/range {v1 .. v6}, Lru/stalker/soc/ArenaHud;->drawWave(Landroid/graphics/Canvas;IIJ)V

    .line 489
    invoke-direct/range {v1 .. v6}, Lru/stalker/soc/ArenaHud;->drawMarkers(Landroid/graphics/Canvas;IIJ)V

    .line 490
    invoke-direct {p0, v2, v5, v6}, Lru/stalker/soc/ArenaHud;->drawBoard(Landroid/graphics/Canvas;J)V

    .line 491
    invoke-direct {p0, v2, v5, v6}, Lru/stalker/soc/ArenaHud;->drawPointsRow(Landroid/graphics/Canvas;J)F

    move-result p1

    .line 492
    invoke-direct {p0, v2, p1, v5, v6}, Lru/stalker/soc/ArenaHud;->drawBlowout(Landroid/graphics/Canvas;FJ)F

    move-result p1

    .line 493
    invoke-direct/range {v1 .. v6}, Lru/stalker/soc/ArenaHud;->drawCapture(Landroid/graphics/Canvas;IIJ)V

    .line 494
    invoke-direct/range {v1 .. v6}, Lru/stalker/soc/ArenaHud;->drawFeed(Landroid/graphics/Canvas;IIJ)V

    .line 495
    invoke-direct/range {v1 .. v6}, Lru/stalker/soc/ArenaHud;->drawDeath(Landroid/graphics/Canvas;IIJ)V

    move-wide v6, v5

    move v5, p1

    .line 496
    invoke-direct/range {v1 .. v7}, Lru/stalker/soc/ArenaHud;->drawAnns(Landroid/graphics/Canvas;IIFJ)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 0

    const/4 p1, 0x0

    return p1
.end method

.method start()V
    .locals 1

    .line 151
    iget-boolean v0, p0, Lru/stalker/soc/ArenaHud;->running:Z

    if-eqz v0, :cond_0

    return-void

    :cond_0
    const/4 v0, 0x1

    .line 152
    iput-boolean v0, p0, Lru/stalker/soc/ArenaHud;->running:Z

    .line 153
    iget-object v0, p0, Lru/stalker/soc/ArenaHud;->tick:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lru/stalker/soc/ArenaHud;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method stop()V
    .locals 1

    const/4 v0, 0x0

    .line 157
    iput-boolean v0, p0, Lru/stalker/soc/ArenaHud;->running:Z

    .line 158
    iget-object v0, p0, Lru/stalker/soc/ArenaHud;->tick:Ljava/lang/Runnable;

    invoke-virtual {p0, v0}, Lru/stalker/soc/ArenaHud;->removeCallbacks(Ljava/lang/Runnable;)Z

    return-void
.end method
