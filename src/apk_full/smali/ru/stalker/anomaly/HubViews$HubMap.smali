.class final Lru/stalker/anomaly/HubViews$HubMap;
.super Landroid/view/View;
.source "HubViews.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/HubViews;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "HubMap"
.end annotation

.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/anomaly/HubViews$HubMap$Spot;,
        Lru/stalker/anomaly/HubViews$HubMap$Listener;
    }
.end annotation


# static fields
.field private static final LANDMARKS:[[Ljava/lang/String;


# instance fields
.field private boltAt:J

.field private final busy:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lru/stalker/anomaly/HubViews$HubMap$Spot;",
            ">;"
        }
    .end annotation
.end field

.field clanFlagsAll:Z

.field clanMode:Z

.field private final clanRaw:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "[",
            "Ljava/lang/Object;",
            ">;"
        }
    .end annotation
.end field

.field private final clans:Ljava/util/Map;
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

.field private downX:F

.field private dragging:Z

.field emission:Z

.field private final faces:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private focusKey:Ljava/lang/String;

.field game:Ljava/lang/String;

.field insetL:F

.field insetR:F

.field private final keep:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation
.end field

.field keepBh:F

.field keepTLh:F

.field keepTLw:F

.field keepTRh:F

.field keepTRw:F

.field private lastOffX:F

.field private lastOffY:F

.field private lastX:F

.field listener:Lru/stalker/anomaly/HubViews$HubMap$Listener;

.field private final map:Landroid/graphics/Bitmap;

.field private final named:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private nextBolt:J

.field private offX:F

.field private offY:F

.field onEmptyTap:Ljava/lang/Runnable;

.field onPan:Ljava/lang/Runnable;

.field private final owners:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final p:Landroid/graphics/Paint;

.field private pan:F

.field private final peopleAll:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation
.end field

.field private final placed:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation
.end field

.field private pressed:Lru/stalker/anomaly/HubViews$HubMap$Spot;

.field private final r:Landroid/graphics/RectF;

.field private scale:F

.field selected:Ljava/lang/String;

.field private final spots:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lru/stalker/anomaly/HubViews$HubMap$Spot;",
            ">;"
        }
    .end annotation
.end field

.field private final tp:Landroid/text/TextPaint;

.field private userPanned:Z


# direct methods
.method static constructor <clinit>()V
    .locals 18

    .line 232
    const-string v0, "l01_escape"

    const-string v1, "soc"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v2

    const-string v0, "l02_garbage"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v3

    const-string v0, "l03_agroprom"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v4

    const-string v0, "l04_darkvalley"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v5

    const-string v0, "l05_bar"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v6

    const-string v0, "l08_yantar"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v7

    const-string v0, "l07_military"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v8

    const-string v0, "l10_radar"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v9

    const-string v0, "l11_pripyat"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v10

    const-string v0, "l12_stancia"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v11

    const-string v0, "l06_rostok"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v12

    const-string v0, "zaton"

    const-string v1, "cop"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v13

    const-string v0, "jupiter"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v14

    const-string v0, "marsh"

    const-string v1, "cs"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v15

    const-string v0, "red_forest"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v16

    const-string v0, "limansk"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v17

    filled-new-array/range {v2 .. v17}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/HubViews$HubMap;->LANDMARKS:[[Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;)V
    .locals 6

    .line 278
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 247
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/HubViews$HubMap;->clans:Ljava/util/Map;

    .line 249
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/HubViews$HubMap;->clanRaw:Ljava/util/List;

    .line 250
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/HubViews$HubMap;->peopleAll:Ljava/util/List;

    const/high16 v0, 0x7fc00000    # Float.NaN

    .line 251
    iput v0, p0, Lru/stalker/anomaly/HubViews$HubMap;->lastOffX:F

    iput v0, p0, Lru/stalker/anomaly/HubViews$HubMap;->lastOffY:F

    .line 255
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/HubViews$HubMap;->spots:Ljava/util/Map;

    .line 256
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/HubViews$HubMap;->faces:Ljava/util/Map;

    .line 258
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/HubViews$HubMap;->owners:Ljava/util/Map;

    .line 263
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    .line 264
    new-instance v0, Landroid/text/TextPaint;

    const/4 v1, 0x1

    invoke-direct {v0, v1}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/HubViews$HubMap;->tp:Landroid/text/TextPaint;

    .line 265
    new-instance v0, Landroid/graphics/RectF;

    invoke-direct {v0}, Landroid/graphics/RectF;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/HubViews$HubMap;->r:Landroid/graphics/RectF;

    .line 268
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    const-wide/16 v4, 0xfa0

    add-long/2addr v2, v4

    iput-wide v2, p0, Lru/stalker/anomaly/HubViews$HubMap;->nextBolt:J

    .line 273
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/HubViews$HubMap;->busy:Ljava/util/List;

    .line 274
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/HubViews$HubMap;->placed:Ljava/util/List;

    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/HubViews$HubMap;->keep:Ljava/util/List;

    .line 275
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/HubViews$HubMap;->named:Ljava/util/Set;

    const v0, 0x7f0101f9

    .line 279
    invoke-static {p1, v0}, Lru/stalker/anomaly/SocialArt;->bmp(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/anomaly/HubViews$HubMap;->map:Landroid/graphics/Bitmap;

    .line 280
    invoke-virtual {p0, v1}, Lru/stalker/anomaly/HubViews$HubMap;->setClickable(Z)V

    .line 281
    new-instance p1, Ljava/util/ArrayList;

    invoke-direct {p1}, Ljava/util/ArrayList;-><init>()V

    invoke-virtual {p0, p1}, Lru/stalker/anomaly/HubViews$HubMap;->setPeople(Ljava/util/List;)V

    return-void
.end method

.method private drawClans(Landroid/graphics/Canvas;FFF)V
    .locals 23

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    .line 742
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->clans:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_0

    goto/16 :goto_8

    .line 743
    :cond_0
    invoke-virtual {v0}, Lru/stalker/anomaly/HubViews$HubMap;->getContext()Landroid/content/Context;

    move-result-object v2

    const-string v3, "sc_flag"

    invoke-static {v2, v3}, Lru/stalker/anomaly/SocialArt;->res(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v2

    invoke-virtual {v0}, Lru/stalker/anomaly/HubViews$HubMap;->getContext()Landroid/content/Context;

    move-result-object v3

    const-string v4, "sc_tg_war"

    invoke-static {v3, v4}, Lru/stalker/anomaly/SocialArt;->res(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 744
    iget-object v4, v0, Lru/stalker/anomaly/HubViews$HubMap;->spots:Ljava/util/Map;

    invoke-interface {v4}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_1
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_14

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Lru/stalker/anomaly/HubViews$HubMap$Spot;

    .line 745
    iget-object v6, v0, Lru/stalker/anomaly/HubViews$HubMap;->clans:Ljava/util/Map;

    iget-object v7, v5, Lru/stalker/anomaly/HubViews$HubMap$Spot;->key:Ljava/lang/String;

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [Ljava/lang/Object;

    if-nez v6, :cond_2

    goto :goto_0

    .line 747
    :cond_2
    iget-boolean v7, v0, Lru/stalker/anomaly/HubViews$HubMap;->clanMode:Z

    const/4 v8, 0x0

    if-eqz v7, :cond_3

    move v7, v8

    goto :goto_1

    :cond_3
    iget-object v7, v5, Lru/stalker/anomaly/HubViews$HubMap$Spot;->people:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    :goto_1
    if-lez v7, :cond_4

    .line 748
    iget-boolean v9, v5, Lru/stalker/anomaly/HubViews$HubMap$Spot;->shown:Z

    if-eqz v9, :cond_1

    :cond_4
    if-nez v7, :cond_5

    iget-boolean v9, v0, Lru/stalker/anomaly/HubViews$HubMap;->clanFlagsAll:Z

    if-nez v9, :cond_5

    iget-boolean v9, v0, Lru/stalker/anomaly/HubViews$HubMap;->clanMode:Z

    if-nez v9, :cond_5

    goto :goto_0

    .line 749
    :cond_5
    iget v9, v5, Lru/stalker/anomaly/HubViews$HubMap$Spot;->x:F

    invoke-direct {v0, v9}, Lru/stalker/anomaly/HubViews$HubMap;->sx(F)F

    move-result v9

    iget v5, v5, Lru/stalker/anomaly/HubViews$HubMap$Spot;->y:F

    invoke-direct {v0, v5}, Lru/stalker/anomaly/HubViews$HubMap;->sy(F)F

    move-result v5

    .line 750
    iget v10, v0, Lru/stalker/anomaly/HubViews$HubMap;->insetL:F

    cmpg-float v10, v9, v10

    if-ltz v10, :cond_1

    iget v10, v0, Lru/stalker/anomaly/HubViews$HubMap;->insetR:F

    sub-float v10, p2, v10

    cmpl-float v10, v9, v10

    if-gtz v10, :cond_1

    const/4 v10, 0x0

    cmpg-float v11, v5, v10

    if-ltz v11, :cond_1

    cmpl-float v11, v5, p3

    if-lez v11, :cond_6

    goto :goto_0

    :cond_6
    const/high16 v11, 0x41500000    # 13.0f

    const/high16 v13, 0x41700000    # 15.0f

    if-nez v7, :cond_7

    const/high16 v14, 0x40a00000    # 5.0f

    .line 751
    invoke-direct {v0, v14}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v14

    goto :goto_3

    :cond_7
    const/16 v14, 0xa

    if-lt v7, v14, :cond_8

    move v14, v13

    goto :goto_2

    :cond_8
    const/4 v14, 0x4

    if-lt v7, v14, :cond_9

    move v14, v11

    goto :goto_2

    :cond_9
    const/high16 v14, 0x41300000    # 11.0f

    :goto_2
    invoke-direct {v0, v14}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v14

    const/high16 v15, 0x40800000    # 4.0f

    invoke-direct {v0, v15}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v15

    add-float/2addr v14, v15

    .line 752
    :goto_3
    aget-object v15, v6, v8

    check-cast v15, Ljava/lang/Integer;

    invoke-virtual {v15}, Ljava/lang/Integer;->intValue()I

    move-result v15

    if-nez v7, :cond_a

    goto :goto_4

    :cond_a
    move v11, v13

    .line 753
    :goto_4
    invoke-direct {v0, v11}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v7

    .line 754
    new-instance v11, Landroid/graphics/RectF;

    const v13, 0x3eb33333    # 0.35f

    mul-float/2addr v13, v14

    add-float/2addr v13, v9

    sub-float/2addr v5, v14

    sub-float v16, v5, v7

    const/high16 v8, 0x40000000    # 2.0f

    invoke-direct {v0, v8}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v18

    add-float v12, v16, v18

    add-float/2addr v7, v13

    invoke-direct {v0, v8}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v16

    move/from16 v18, v8

    add-float v8, v5, v16

    invoke-direct {v11, v13, v12, v7, v8}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/4 v7, -0x1

    const/high16 v8, 0x40400000    # 3.0f

    if-eqz v2, :cond_b

    .line 756
    iget-object v12, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v12, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 757
    iget-object v12, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    invoke-direct {v0, v8}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v13

    const/high16 v7, -0x12000000

    invoke-virtual {v12, v13, v10, v10, v7}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 758
    iget-object v7, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    invoke-static {v1, v2, v11, v15, v7}, Lru/stalker/anomaly/SocialArt;->tinted(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;ILandroid/graphics/Paint;)V

    .line 759
    iget-object v7, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v7}, Landroid/graphics/Paint;->clearShadowLayer()V

    .line 761
    :cond_b
    new-instance v7, Landroid/graphics/RectF;

    invoke-direct {v7, v11}, Landroid/graphics/RectF;-><init>(Landroid/graphics/RectF;)V

    const/4 v12, 0x1

    .line 762
    aget-object v13, v6, v12

    invoke-static {v13}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v13

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v10, "["

    invoke-direct {v12, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, "]"

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 763
    iget-object v12, v0, Lru/stalker/anomaly/HubViews$HubMap;->tp:Landroid/text/TextPaint;

    sget-object v13, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v12, v13}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 764
    iget-object v12, v0, Lru/stalker/anomaly/HubViews$HubMap;->tp:Landroid/text/TextPaint;

    iget-boolean v13, v0, Lru/stalker/anomaly/HubViews$HubMap;->clanMode:Z

    if-eqz v13, :cond_c

    const/high16 v13, 0x41300000    # 11.0f

    goto :goto_5

    :cond_c
    const/high16 v13, 0x41100000    # 9.0f

    :goto_5
    invoke-direct {v0, v13}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v13

    invoke-virtual {v12, v13}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 765
    iget-object v12, v0, Lru/stalker/anomaly/HubViews$HubMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v12, v10}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v12

    .line 768
    iget-boolean v13, v0, Lru/stalker/anomaly/HubViews$HubMap;->clanMode:Z

    if-eqz v13, :cond_e

    .line 769
    new-instance v13, Landroid/graphics/RectF;

    iget v8, v11, Landroid/graphics/RectF;->right:F

    move-object/from16 v19, v2

    iget v2, v11, Landroid/graphics/RectF;->top:F

    move-object/from16 v20, v4

    iget v4, v11, Landroid/graphics/RectF;->right:F

    move/from16 v21, v4

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-direct {v0, v4}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v22

    add-float v4, v21, v22

    add-float/2addr v4, v12

    iget v12, v11, Landroid/graphics/RectF;->bottom:F

    invoke-direct {v13, v8, v2, v4, v12}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 770
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->placed:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_d
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Landroid/graphics/RectF;

    invoke-static {v4, v13}, Landroid/graphics/RectF;->intersects(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    move-result v4

    if-eqz v4, :cond_d

    const/4 v8, 0x0

    goto :goto_6

    :cond_e
    move-object/from16 v19, v2

    move-object/from16 v20, v4

    :cond_f
    const/4 v8, 0x1

    .line 772
    :goto_6
    iget-boolean v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->clanFlagsAll:Z

    if-nez v2, :cond_10

    iget-boolean v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->clanMode:Z

    if-eqz v2, :cond_11

    :cond_10
    if-eqz v8, :cond_11

    .line 773
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->tp:Landroid/text/TextPaint;

    const v4, 0x3d23d70a    # 0.04f

    invoke-virtual {v2, v4}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 774
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v2, v10}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v2

    .line 775
    iget v4, v11, Landroid/graphics/RectF;->right:F

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-direct {v0, v8}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v8

    add-float/2addr v4, v8

    invoke-virtual {v11}, Landroid/graphics/RectF;->centerY()F

    move-result v8

    iget-object v11, v0, Lru/stalker/anomaly/HubViews$HubMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v11}, Landroid/text/TextPaint;->descent()F

    move-result v11

    iget-object v12, v0, Lru/stalker/anomaly/HubViews$HubMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v12}, Landroid/text/TextPaint;->ascent()F

    move-result v12

    add-float/2addr v11, v12

    div-float v11, v11, v18

    sub-float/2addr v8, v11

    .line 776
    iget-object v11, v0, Lru/stalker/anomaly/HubViews$HubMap;->tp:Landroid/text/TextPaint;

    const/high16 v12, 0x40400000    # 3.0f

    invoke-direct {v0, v12}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v13

    const/high16 v12, -0x1000000

    move/from16 v17, v2

    const/4 v2, 0x0

    invoke-virtual {v11, v13, v2, v2, v12}, Landroid/text/TextPaint;->setShadowLayer(FFFI)V

    .line 777
    iget-object v11, v0, Lru/stalker/anomaly/HubViews$HubMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v11, v15}, Landroid/text/TextPaint;->setColor(I)V

    .line 778
    iget-object v11, v0, Lru/stalker/anomaly/HubViews$HubMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v10, v4, v8, v11}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 779
    iget-object v8, v0, Lru/stalker/anomaly/HubViews$HubMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v8}, Landroid/text/TextPaint;->clearShadowLayer()V

    .line 780
    iget-object v8, v0, Lru/stalker/anomaly/HubViews$HubMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v8, v2}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    add-float v4, v4, v17

    .line 781
    iput v4, v7, Landroid/graphics/RectF;->right:F

    .line 783
    :cond_11
    sget-object v2, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    const/4 v4, 0x2

    aget-object v4, v6, v4

    invoke-virtual {v2, v4}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_13

    const/high16 v2, 0x40f00000    # 7.5f

    .line 785
    invoke-direct {v0, v2}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v2

    const v4, 0x3f0ccccd    # 0.55f

    mul-float/2addr v14, v4

    sub-float/2addr v9, v14

    sub-float/2addr v9, v2

    sub-float/2addr v5, v2

    const/high16 v12, 0x40400000    # 3.0f

    invoke-direct {v0, v12}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v4

    add-float/2addr v5, v4

    .line 786
    iget-object v4, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    const v6, -0xf4f4f7

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v4, 0x3fc00000    # 1.5f

    .line 787
    invoke-direct {v0, v4}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v4

    add-float/2addr v4, v2

    iget-object v6, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v9, v5, v4, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 788
    iget-object v4, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    const/high16 v6, 0x429e0000    # 79.0f

    mul-float v6, v6, p4

    const/high16 v8, 0x43300000    # 176.0f

    add-float/2addr v6, v8

    float-to-int v6, v6

    shl-int/lit8 v6, v6, 0x18

    const v8, 0xd8402a

    or-int/2addr v6, v8

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 789
    iget-object v4, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v9, v5, v2, v4}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 790
    new-instance v4, Landroid/graphics/RectF;

    const v6, 0x3f2e147b    # 0.68f

    mul-float/2addr v6, v2

    sub-float v8, v9, v6

    sub-float v10, v5, v6

    add-float v11, v9, v6

    add-float/2addr v6, v5

    invoke-direct {v4, v8, v10, v11, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    const/16 v6, -0xf20

    if-eqz v3, :cond_12

    .line 792
    iget-object v8, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    const/4 v10, -0x1

    invoke-virtual {v8, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 793
    iget-object v8, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    invoke-static {v1, v3, v4, v6, v8}, Lru/stalker/anomaly/SocialArt;->tinted(Landroid/graphics/Canvas;Landroid/graphics/Bitmap;Landroid/graphics/RectF;ILandroid/graphics/Paint;)V

    goto :goto_7

    .line 795
    :cond_12
    iget-object v4, v0, Lru/stalker/anomaly/HubViews$HubMap;->tp:Landroid/text/TextPaint;

    const/high16 v8, 0x41200000    # 10.0f

    invoke-direct {v0, v8}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v8

    invoke-virtual {v4, v8}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 796
    iget-object v4, v0, Lru/stalker/anomaly/HubViews$HubMap;->tp:Landroid/text/TextPaint;

    sget-object v8, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v4, v8}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 797
    iget-object v4, v0, Lru/stalker/anomaly/HubViews$HubMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v4, v6}, Landroid/text/TextPaint;->setColor(I)V

    .line 798
    iget-object v4, v0, Lru/stalker/anomaly/HubViews$HubMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v4}, Landroid/text/TextPaint;->descent()F

    move-result v4

    iget-object v6, v0, Lru/stalker/anomaly/HubViews$HubMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v6}, Landroid/text/TextPaint;->ascent()F

    move-result v6

    add-float/2addr v4, v6

    div-float v4, v4, v18

    sub-float v4, v5, v4

    iget-object v6, v0, Lru/stalker/anomaly/HubViews$HubMap;->tp:Landroid/text/TextPaint;

    const-string v8, "!"

    invoke-virtual {v1, v8, v9, v4, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 799
    iget-object v4, v0, Lru/stalker/anomaly/HubViews$HubMap;->tp:Landroid/text/TextPaint;

    sget-object v6, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v4, v6}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    :goto_7
    sub-float v4, v9, v2

    sub-float v6, v5, v2

    add-float/2addr v9, v2

    add-float/2addr v5, v2

    .line 801
    invoke-virtual {v7, v4, v6, v9, v5}, Landroid/graphics/RectF;->union(FFFF)V

    .line 803
    :cond_13
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->placed:Ljava/util/List;

    invoke-interface {v2, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object/from16 v2, v19

    move-object/from16 v4, v20

    goto/16 :goto_0

    :cond_14
    :goto_8
    return-void
.end method

.method private face(I)Landroid/graphics/Bitmap;
    .locals 2

    .line 423
    iget-object v0, p0, Lru/stalker/anomaly/HubViews$HubMap;->faces:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/graphics/Bitmap;

    if-nez v0, :cond_0

    .line 425
    invoke-virtual {p0}, Lru/stalker/anomaly/HubViews$HubMap;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lru/stalker/anomaly/SocialArt;->avatar(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v0

    .line 426
    iget-object v1, p0, Lru/stalker/anomaly/HubViews$HubMap;->faces:Ljava/util/Map;

    invoke-static {p1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object p1

    invoke-interface {v1, p1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    return-object v0
.end method

.method static keyOfSec(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const/4 v0, 0x0

    if-nez p0, :cond_0

    move-object p0, v0

    goto :goto_0

    .line 344
    :cond_0
    sget-object v1, Lru/stalker/anomaly/SocialViews;->LEVEL_POS:Ljava/util/Map;

    invoke-static {p0}, Lru/stalker/anomaly/HubViews$HubMap;->strip(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v1, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [F

    :goto_0
    if-nez p0, :cond_1

    return-object v0

    :cond_1
    const/4 v0, 0x0

    .line 345
    aget v0, p0, v0

    const/high16 v1, 0x42200000    # 40.0f

    mul-float/2addr v0, v1

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result v0

    const/4 v2, 0x1

    aget p0, p0, v2

    mul-float/2addr p0, v1

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ":"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private label(Landroid/graphics/Canvas;Ljava/lang/String;FFIF)V
    .locals 3

    .line 808
    iget-object v0, p0, Lru/stalker/anomaly/HubViews$HubMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v0, p6}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 809
    iget-object p6, p0, Lru/stalker/anomaly/HubViews$HubMap;->tp:Landroid/text/TextPaint;

    const v0, 0x3dcccccd    # 0.1f

    invoke-virtual {p6, v0}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 810
    iget-object p6, p0, Lru/stalker/anomaly/HubViews$HubMap;->tp:Landroid/text/TextPaint;

    sget-object v0, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {p6, v0}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 811
    iget-object p6, p0, Lru/stalker/anomaly/HubViews$HubMap;->tp:Landroid/text/TextPaint;

    const/high16 v0, -0x10000000

    invoke-virtual {p6, v0}, Landroid/text/TextPaint;->setColor(I)V

    .line 812
    iget-object p6, p0, Lru/stalker/anomaly/HubViews$HubMap;->tp:Landroid/text/TextPaint;

    new-instance v0, Landroid/graphics/BlurMaskFilter;

    const/high16 v1, 0x40600000    # 3.5f

    invoke-direct {p0, v1}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v1

    sget-object v2, Landroid/graphics/BlurMaskFilter$Blur;->NORMAL:Landroid/graphics/BlurMaskFilter$Blur;

    invoke-direct {v0, v1, v2}, Landroid/graphics/BlurMaskFilter;-><init>(FLandroid/graphics/BlurMaskFilter$Blur;)V

    invoke-virtual {p6, v0}, Landroid/text/TextPaint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 813
    iget-object p6, p0, Lru/stalker/anomaly/HubViews$HubMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {p1, p2, p3, p4, p6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 814
    iget-object p6, p0, Lru/stalker/anomaly/HubViews$HubMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {p1, p2, p3, p4, p6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 815
    iget-object p6, p0, Lru/stalker/anomaly/HubViews$HubMap;->tp:Landroid/text/TextPaint;

    const/4 v0, 0x0

    invoke-virtual {p6, v0}, Landroid/text/TextPaint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 816
    iget-object p6, p0, Lru/stalker/anomaly/HubViews$HubMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {p6, p5}, Landroid/text/TextPaint;->setColor(I)V

    .line 817
    iget-object p5, p0, Lru/stalker/anomaly/HubViews$HubMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {p1, p2, p3, p4, p5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 818
    iget-object p1, p0, Lru/stalker/anomaly/HubViews$HubMap;->tp:Landroid/text/TextPaint;

    sget-object p2, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {p1, p2}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 819
    iget-object p1, p0, Lru/stalker/anomaly/HubViews$HubMap;->tp:Landroid/text/TextPaint;

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    return-void
.end method

.method static synthetic lambda$onDraw$0(Lru/stalker/anomaly/HubViews$HubMap$Spot;Lru/stalker/anomaly/HubViews$HubMap$Spot;)I
    .locals 0

    .line 598
    iget-object p1, p1, Lru/stalker/anomaly/HubViews$HubMap$Spot;->people:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    iget-object p0, p0, Lru/stalker/anomaly/HubViews$HubMap$Spot;->people:Ljava/util/List;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    sub-int/2addr p1, p0

    return p1
.end method

.method private nearest(FF)Lru/stalker/anomaly/HubViews$HubMap$Spot;
    .locals 6

    const/high16 v0, 0x42000000    # 32.0f

    .line 466
    invoke-direct {p0, v0}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v1

    invoke-direct {p0, v0}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v0

    mul-float/2addr v1, v0

    .line 467
    iget-object v0, p0, Lru/stalker/anomaly/HubViews$HubMap;->spots:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v2, 0x0

    :cond_0
    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/anomaly/HubViews$HubMap$Spot;

    .line 468
    iget v4, v3, Lru/stalker/anomaly/HubViews$HubMap$Spot;->x:F

    invoke-direct {p0, v4}, Lru/stalker/anomaly/HubViews$HubMap;->sx(F)F

    move-result v4

    sub-float/2addr v4, p1

    iget v5, v3, Lru/stalker/anomaly/HubViews$HubMap$Spot;->y:F

    invoke-direct {p0, v5}, Lru/stalker/anomaly/HubViews$HubMap;->sy(F)F

    move-result v5

    sub-float/2addr v5, p2

    mul-float/2addr v4, v4

    mul-float/2addr v5, v5

    add-float/2addr v4, v5

    cmpg-float v5, v4, v1

    if-gez v5, :cond_0

    move-object v2, v3

    move v1, v4

    goto :goto_0

    :cond_1
    return-object v2
.end method

.method static placeKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 370
    invoke-static {p0, p1}, Lru/stalker/anomaly/SocialViews$SectionMap;->sectionOf(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    const/4 p1, 0x0

    if-nez p0, :cond_0

    return-object p1

    .line 372
    :cond_0
    sget-object v0, Lru/stalker/anomaly/SocialViews;->LEVEL_POS:Ljava/util/Map;

    invoke-static {p0}, Lru/stalker/anomaly/HubViews$HubMap;->strip(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [F

    if-nez p0, :cond_1

    return-object p1

    :cond_1
    const/4 p1, 0x0

    .line 373
    aget p1, p0, p1

    const/high16 v0, 0x42200000    # 40.0f

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    const/4 v1, 0x1

    aget p0, p0, v1

    mul-float/2addr p0, v0

    invoke-static {p0}, Ljava/lang/Math;->round(F)I

    move-result p0

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ":"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private px(F)F
    .locals 1

    .line 284
    invoke-virtual {p0}, Lru/stalker/anomaly/HubViews$HubMap;->getContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0, p1}, Lru/stalker/anomaly/HubViews;->px(Landroid/content/Context;F)F

    move-result p1

    return p1
.end method

.method private rebuild()V
    .locals 11

    .line 312
    iget-object v0, p0, Lru/stalker/anomaly/HubViews$HubMap;->spots:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 313
    iget-object v0, p0, Lru/stalker/anomaly/HubViews$HubMap;->clans:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 314
    iget-object v0, p0, Lru/stalker/anomaly/HubViews$HubMap;->game:Ljava/lang/String;

    const/4 v1, 0x1

    const/4 v2, 0x0

    if-nez v0, :cond_0

    sget-object v0, Lru/stalker/anomaly/HubViews$HubMap;->LANDMARKS:[[Ljava/lang/String;

    array-length v3, v0

    move v4, v2

    :goto_0
    if-ge v4, v3, :cond_2

    aget-object v5, v0, v4

    aget-object v6, v5, v1

    aget-object v5, v5, v2

    invoke-direct {p0, v6, v5}, Lru/stalker/anomaly/HubViews$HubMap;->spot(Ljava/lang/String;Ljava/lang/String;)Lru/stalker/anomaly/HubViews$HubMap$Spot;

    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 315
    :cond_0
    sget-object v0, Lru/stalker/anomaly/SocialViews$SectionMap;->SECS:[Lru/stalker/anomaly/SocialViews$SectionMap$Sec;

    array-length v3, v0

    move v4, v2

    :goto_1
    if-ge v4, v3, :cond_2

    aget-object v5, v0, v4

    iget-object v6, v5, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;->game:Ljava/lang/String;

    iget-object v7, p0, Lru/stalker/anomaly/HubViews$HubMap;->game:Ljava/lang/String;

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_1

    iget-object v6, p0, Lru/stalker/anomaly/HubViews$HubMap;->game:Ljava/lang/String;

    iget-object v5, v5, Lru/stalker/anomaly/SocialViews$SectionMap$Sec;->level:Ljava/lang/String;

    invoke-static {v5}, Lru/stalker/anomaly/HubViews$HubMap;->strip(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v6, v5}, Lru/stalker/anomaly/HubViews$HubMap;->spot(Ljava/lang/String;Ljava/lang/String;)Lru/stalker/anomaly/HubViews$HubMap$Spot;

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 318
    :cond_2
    iget-object v0, p0, Lru/stalker/anomaly/HubViews$HubMap;->clanRaw:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_3
    :goto_2
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_8

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, [Ljava/lang/Object;

    .line 319
    aget-object v4, v3, v2

    check-cast v4, Ljava/lang/String;

    .line 320
    iget-object v5, p0, Lru/stalker/anomaly/HubViews$HubMap;->game:Ljava/lang/String;

    if-eqz v5, :cond_4

    invoke-virtual {v5, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_4

    goto :goto_2

    .line 321
    :cond_4
    aget-object v5, v3, v1

    check-cast v5, Ljava/lang/String;

    invoke-static {v4, v5}, Lru/stalker/anomaly/SocialViews$SectionMap;->sectionOf(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Lru/stalker/anomaly/HubViews$HubMap;->strip(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    invoke-direct {p0, v4, v5}, Lru/stalker/anomaly/HubViews$HubMap;->spot(Ljava/lang/String;Ljava/lang/String;)Lru/stalker/anomaly/HubViews$HubMap$Spot;

    move-result-object v5

    if-nez v5, :cond_5

    goto :goto_2

    .line 323
    :cond_5
    iget-object v6, p0, Lru/stalker/anomaly/HubViews$HubMap;->clans:Ljava/util/Map;

    iget-object v7, v5, Lru/stalker/anomaly/HubViews$HubMap$Spot;->key:Ljava/lang/String;

    invoke-interface {v6, v7}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, [Ljava/lang/Object;

    const/4 v7, 0x4

    const/4 v8, 0x3

    const/4 v9, 0x2

    if-eqz v6, :cond_7

    .line 325
    iget-object v10, v5, Lru/stalker/anomaly/HubViews$HubMap$Spot;->game:Ljava/lang/String;

    invoke-virtual {v4, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_6

    aget-object v10, v6, v8

    invoke-virtual {v4, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_6

    goto :goto_3

    .line 326
    :cond_6
    sget-object v4, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    aget-object v3, v3, v7

    invoke-virtual {v4, v3}, Ljava/lang/Boolean;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_3

    sget-object v3, Ljava/lang/Boolean;->TRUE:Ljava/lang/Boolean;

    aput-object v3, v6, v9

    goto :goto_2

    .line 325
    :cond_7
    :goto_3
    iget-object v6, p0, Lru/stalker/anomaly/HubViews$HubMap;->clans:Ljava/util/Map;

    iget-object v5, v5, Lru/stalker/anomaly/HubViews$HubMap$Spot;->key:Ljava/lang/String;

    aget-object v9, v3, v9

    aget-object v8, v3, v8

    aget-object v3, v3, v7

    filled-new-array {v9, v8, v3, v4}, [Ljava/lang/Object;

    move-result-object v3

    invoke-interface {v6, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_2

    .line 328
    :cond_8
    iget-object v0, p0, Lru/stalker/anomaly/HubViews$HubMap;->peopleAll:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_9
    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_e

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lorg/json/JSONObject;

    .line 329
    const-string v2, "online"

    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v2

    if-eqz v2, :cond_9

    .line 330
    const-string v3, "state"

    invoke-virtual {v2, v3}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "game"

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_a

    goto :goto_4

    .line 331
    :cond_a
    invoke-virtual {v2, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v4, "level"

    const-string v5, ""

    invoke-virtual {v2, v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-static {v3, v2}, Lru/stalker/anomaly/SocialViews$SectionMap;->sectionOf(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    if-eqz v2, :cond_9

    .line 332
    iget-object v4, p0, Lru/stalker/anomaly/HubViews$HubMap;->game:Ljava/lang/String;

    if-eqz v4, :cond_b

    invoke-virtual {v4, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_b

    goto :goto_4

    .line 333
    :cond_b
    invoke-static {v2}, Lru/stalker/anomaly/HubViews$HubMap;->strip(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    .line 334
    invoke-direct {p0, v3, v2}, Lru/stalker/anomaly/HubViews$HubMap;->spot(Ljava/lang/String;Ljava/lang/String;)Lru/stalker/anomaly/HubViews$HubMap$Spot;

    move-result-object v4

    if-nez v4, :cond_c

    goto :goto_4

    .line 336
    :cond_c
    iget-object v5, v4, Lru/stalker/anomaly/HubViews$HubMap$Spot;->people:Ljava/util/List;

    invoke-interface {v5}, Ljava/util/List;->isEmpty()Z

    move-result v5

    if-eqz v5, :cond_d

    iget-object v5, v4, Lru/stalker/anomaly/HubViews$HubMap$Spot;->game:Ljava/lang/String;

    invoke-virtual {v3, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    if-nez v5, :cond_d

    invoke-direct {p0, v4, v3, v2}, Lru/stalker/anomaly/HubViews$HubMap;->retag(Lru/stalker/anomaly/HubViews$HubMap$Spot;Ljava/lang/String;Ljava/lang/String;)Lru/stalker/anomaly/HubViews$HubMap$Spot;

    move-result-object v4

    .line 337
    :cond_d
    iget-object v2, v4, Lru/stalker/anomaly/HubViews$HubMap$Spot;->people:Ljava/util/List;

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 339
    :cond_e
    invoke-virtual {p0}, Lru/stalker/anomaly/HubViews$HubMap;->invalidate()V

    return-void
.end method

.method private retag(Lru/stalker/anomaly/HubViews$HubMap$Spot;Ljava/lang/String;Ljava/lang/String;)Lru/stalker/anomaly/HubViews$HubMap$Spot;
    .locals 6

    .line 416
    new-instance v0, Lru/stalker/anomaly/HubViews$HubMap$Spot;

    iget v1, p1, Lru/stalker/anomaly/HubViews$HubMap$Spot;->x:F

    iget v2, p1, Lru/stalker/anomaly/HubViews$HubMap$Spot;->y:F

    iget-object v5, p1, Lru/stalker/anomaly/HubViews$HubMap$Spot;->name:Ljava/lang/String;

    move-object v3, p2

    move-object v4, p3

    invoke-direct/range {v0 .. v5}, Lru/stalker/anomaly/HubViews$HubMap$Spot;-><init>(FFLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 417
    iget-object p2, p1, Lru/stalker/anomaly/HubViews$HubMap$Spot;->key:Ljava/lang/String;

    iput-object p2, v0, Lru/stalker/anomaly/HubViews$HubMap$Spot;->key:Ljava/lang/String;

    .line 418
    iget-object p2, p0, Lru/stalker/anomaly/HubViews$HubMap;->spots:Ljava/util/Map;

    invoke-interface {p2}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p2

    invoke-interface {p2}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p2

    :cond_0
    invoke-interface {p2}, Ljava/util/Iterator;->hasNext()Z

    move-result p3

    if-eqz p3, :cond_1

    invoke-interface {p2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/util/Map$Entry;

    invoke-interface {p3}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v1

    if-ne v1, p1, :cond_0

    invoke-interface {p3, v0}, Ljava/util/Map$Entry;->setValue(Ljava/lang/Object;)Ljava/lang/Object;

    :cond_1
    return-object v0
.end method

.method private spot(Ljava/lang/String;Ljava/lang/String;)Lru/stalker/anomaly/HubViews$HubMap$Spot;
    .locals 12

    .line 400
    sget-object v0, Lru/stalker/anomaly/SocialViews;->LEVEL_POS:Ljava/util/Map;

    invoke-interface {v0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [F

    if-nez v0, :cond_0

    const/4 p1, 0x0

    return-object p1

    :cond_0
    const/4 v1, 0x0

    .line 402
    aget v2, v0, v1

    const/high16 v3, 0x42200000    # 40.0f

    mul-float/2addr v2, v3

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v2

    const/4 v4, 0x1

    aget v5, v0, v4

    mul-float/2addr v5, v3

    invoke-static {v5}, Ljava/lang/Math;->round(F)I

    move-result v3

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, ":"

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    .line 403
    iget-object v3, p0, Lru/stalker/anomaly/HubViews$HubMap;->spots:Ljava/util/Map;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/anomaly/HubViews$HubMap$Spot;

    if-nez v3, :cond_2

    .line 405
    invoke-static {p1, p2}, Lru/stalker/anomaly/SocialViews$SectionMap;->key(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lru/stalker/anomaly/SocialViews$SectionMap;->nameOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 406
    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-static {p2}, Lru/stalker/anomaly/SocialViews$SectionMap;->nameOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    :cond_1
    move-object v11, v5

    .line 407
    new-instance v6, Lru/stalker/anomaly/HubViews$HubMap$Spot;

    aget v7, v0, v1

    aget v8, v0, v4

    move-object v9, p1

    move-object v10, p2

    invoke-direct/range {v6 .. v11}, Lru/stalker/anomaly/HubViews$HubMap$Spot;-><init>(FFLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V

    .line 408
    iput-object v2, v6, Lru/stalker/anomaly/HubViews$HubMap$Spot;->key:Ljava/lang/String;

    .line 409
    iget-object p1, p0, Lru/stalker/anomaly/HubViews$HubMap;->spots:Ljava/util/Map;

    invoke-interface {p1, v2, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object v6

    :cond_2
    return-object v3
.end method

.method static strip(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    if-eqz p0, :cond_1

    .line 309
    const-string v0, "a/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "n/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    const-string v0, "t/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    :cond_0
    const/4 v0, 0x2

    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :cond_1
    return-object p0
.end method

.method private sx(F)F
    .locals 2

    .line 431
    iget v0, p0, Lru/stalker/anomaly/HubViews$HubMap;->offX:F

    iget-object v1, p0, Lru/stalker/anomaly/HubViews$HubMap;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr p1, v1

    iget v1, p0, Lru/stalker/anomaly/HubViews$HubMap;->scale:F

    mul-float/2addr p1, v1

    add-float/2addr v0, p1

    return v0
.end method

.method private sy(F)F
    .locals 2

    .line 432
    iget v0, p0, Lru/stalker/anomaly/HubViews$HubMap;->offY:F

    iget-object v1, p0, Lru/stalker/anomaly/HubViews$HubMap;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v1}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v1

    int-to-float v1, v1

    mul-float/2addr p1, v1

    iget v1, p0, Lru/stalker/anomaly/HubViews$HubMap;->scale:F

    mul-float/2addr p1, v1

    add-float/2addr v0, p1

    return v0
.end method


# virtual methods
.method clanAt(Ljava/lang/String;)[Ljava/lang/Object;
    .locals 1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 366
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/HubViews$HubMap;->clans:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, [Ljava/lang/Object;

    return-object p1
.end method

.method focus(Ljava/lang/String;)V
    .locals 0

    .line 352
    iput-object p1, p0, Lru/stalker/anomaly/HubViews$HubMap;->focusKey:Ljava/lang/String;

    .line 353
    invoke-virtual {p0}, Lru/stalker/anomaly/HubViews$HubMap;->invalidate()V

    return-void
.end method

.method keyOf(Lru/stalker/anomaly/HubViews$HubMap$Spot;)Ljava/lang/String;
    .locals 3

    .line 395
    iget-object v0, p0, Lru/stalker/anomaly/HubViews$HubMap;->spots:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/util/Map$Entry;

    invoke-interface {v1}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v2

    if-ne v2, p1, :cond_0

    invoke-interface {v1}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Ljava/lang/String;

    return-object p1

    :cond_1
    const/4 p1, 0x0

    return-object p1
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 38

    move-object/from16 v0, p0

    .line 475
    invoke-virtual {v0}, Lru/stalker/anomaly/HubViews$HubMap;->getWidth()I

    move-result v1

    int-to-float v4, v1

    invoke-virtual {v0}, Lru/stalker/anomaly/HubViews$HubMap;->getHeight()I

    move-result v1

    int-to-float v5, v1

    .line 476
    iget-object v1, v0, Lru/stalker/anomaly/HubViews$HubMap;->map:Landroid/graphics/Bitmap;

    if-eqz v1, :cond_50

    const/4 v13, 0x0

    cmpg-float v1, v4, v13

    if-gtz v1, :cond_0

    goto/16 :goto_2c

    .line 477
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v14

    .line 478
    iget-object v1, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    const/4 v7, 0x0

    invoke-virtual {v1, v7}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 479
    iget-object v1, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v7}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    .line 480
    iget-object v1, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v7}, Landroid/graphics/Paint;->setMaskFilter(Landroid/graphics/MaskFilter;)Landroid/graphics/MaskFilter;

    .line 481
    iget-object v1, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    const v8, -0xf4f4f7

    invoke-virtual {v1, v8}, Landroid/graphics/Paint;->setColor(I)V

    const/4 v3, 0x0

    .line 482
    iget-object v6, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    const/4 v2, 0x0

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move v9, v4

    const v2, 0x3e99999a    # 0.3f

    mul-float v4, v9, v2

    .line 484
    iget v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->insetL:F

    sub-float v2, v9, v2

    iget v3, v0, Lru/stalker/anomaly/HubViews$HubMap;->insetR:F

    sub-float/2addr v2, v3

    invoke-static {v4, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    .line 485
    iget-object v3, v0, Lru/stalker/anomaly/HubViews$HubMap;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    div-float v3, v2, v3

    iget-object v4, v0, Lru/stalker/anomaly/HubViews$HubMap;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v4}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v4

    int-to-float v4, v4

    div-float v4, v5, v4

    invoke-static {v3, v4}, Ljava/lang/Math;->max(FF)F

    move-result v3

    iput v3, v0, Lru/stalker/anomaly/HubViews$HubMap;->scale:F

    .line 486
    iget-object v3, v0, Lru/stalker/anomaly/HubViews$HubMap;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v3}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    iget v4, v0, Lru/stalker/anomaly/HubViews$HubMap;->scale:F

    mul-float/2addr v3, v4

    iget v4, v0, Lru/stalker/anomaly/HubViews$HubMap;->insetL:F

    sub-float v6, v2, v3

    const/high16 v10, 0x40000000    # 2.0f

    div-float/2addr v6, v10

    add-float/2addr v4, v6

    .line 487
    iget v6, v0, Lru/stalker/anomaly/HubViews$HubMap;->insetR:F

    sub-float v6, v9, v6

    sub-float/2addr v6, v3

    invoke-static {v4, v6}, Ljava/lang/Math;->min(FF)F

    move-result v6

    iget v11, v0, Lru/stalker/anomaly/HubViews$HubMap;->insetL:F

    invoke-static {v4, v11}, Ljava/lang/Math;->max(FF)F

    move-result v11

    .line 489
    iget-boolean v12, v0, Lru/stalker/anomaly/HubViews$HubMap;->userPanned:Z

    if-nez v12, :cond_2

    .line 491
    iget-object v12, v0, Lru/stalker/anomaly/HubViews$HubMap;->spots:Ljava/util/Map;

    invoke-interface {v12}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v12

    invoke-interface {v12}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v12

    move/from16 v16, v13

    move/from16 v17, v16

    :goto_0
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v18

    if-eqz v18, :cond_1

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v18

    move-object/from16 v8, v18

    check-cast v8, Lru/stalker/anomaly/HubViews$HubMap$Spot;

    move/from16 v18, v10

    iget-object v10, v8, Lru/stalker/anomaly/HubViews$HubMap$Spot;->people:Ljava/util/List;

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v10

    int-to-float v10, v10

    add-float v16, v16, v10

    iget v10, v8, Lru/stalker/anomaly/HubViews$HubMap$Spot;->x:F

    iget-object v8, v8, Lru/stalker/anomaly/HubViews$HubMap$Spot;->people:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    int-to-float v8, v8

    mul-float/2addr v10, v8

    add-float v17, v17, v10

    move/from16 v10, v18

    const v8, -0xf4f4f7

    goto :goto_0

    :cond_1
    move/from16 v18, v10

    cmpl-float v8, v16, v13

    if-lez v8, :cond_3

    .line 492
    iget v8, v0, Lru/stalker/anomaly/HubViews$HubMap;->insetL:F

    div-float v10, v2, v18

    add-float/2addr v8, v10

    div-float v17, v17, v16

    mul-float v17, v17, v3

    sub-float v8, v8, v17

    sub-float/2addr v8, v4

    iput v8, v0, Lru/stalker/anomaly/HubViews$HubMap;->pan:F

    goto :goto_1

    :cond_2
    move/from16 v18, v10

    .line 494
    :cond_3
    :goto_1
    iget-object v8, v0, Lru/stalker/anomaly/HubViews$HubMap;->focusKey:Ljava/lang/String;

    const/4 v10, 0x1

    if-eqz v8, :cond_5

    .line 495
    iget-object v12, v0, Lru/stalker/anomaly/HubViews$HubMap;->spots:Ljava/util/Map;

    invoke-interface {v12, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lru/stalker/anomaly/HubViews$HubMap$Spot;

    if-eqz v8, :cond_4

    .line 497
    iget v12, v0, Lru/stalker/anomaly/HubViews$HubMap;->insetL:F

    div-float v2, v2, v18

    add-float/2addr v12, v2

    iget v2, v8, Lru/stalker/anomaly/HubViews$HubMap$Spot;->x:F

    mul-float/2addr v2, v3

    sub-float/2addr v12, v2

    sub-float/2addr v12, v4

    iput v12, v0, Lru/stalker/anomaly/HubViews$HubMap;->pan:F

    .line 498
    iput-boolean v10, v0, Lru/stalker/anomaly/HubViews$HubMap;->userPanned:Z

    .line 500
    :cond_4
    iput-object v7, v0, Lru/stalker/anomaly/HubViews$HubMap;->focusKey:Ljava/lang/String;

    :cond_5
    sub-float/2addr v6, v4

    sub-float/2addr v11, v4

    .line 502
    iget v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->pan:F

    invoke-static {v11, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v6, v2}, Ljava/lang/Math;->max(FF)F

    move-result v2

    iput v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->pan:F

    add-float/2addr v4, v2

    .line 503
    iput v4, v0, Lru/stalker/anomaly/HubViews$HubMap;->offX:F

    .line 504
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v2}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v2

    int-to-float v2, v2

    iget v3, v0, Lru/stalker/anomaly/HubViews$HubMap;->scale:F

    mul-float/2addr v2, v3

    sub-float v2, v5, v2

    div-float v2, v2, v18

    iput v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->offY:F

    .line 505
    iget-object v3, v0, Lru/stalker/anomaly/HubViews$HubMap;->r:Landroid/graphics/RectF;

    iget v4, v0, Lru/stalker/anomaly/HubViews$HubMap;->offX:F

    iget-object v6, v0, Lru/stalker/anomaly/HubViews$HubMap;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v6}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v6

    int-to-float v6, v6

    iget v8, v0, Lru/stalker/anomaly/HubViews$HubMap;->scale:F

    mul-float/2addr v6, v8

    add-float/2addr v6, v4

    iget v8, v0, Lru/stalker/anomaly/HubViews$HubMap;->offY:F

    iget-object v11, v0, Lru/stalker/anomaly/HubViews$HubMap;->map:Landroid/graphics/Bitmap;

    invoke-virtual {v11}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v11

    int-to-float v11, v11

    iget v12, v0, Lru/stalker/anomaly/HubViews$HubMap;->scale:F

    mul-float/2addr v11, v12

    add-float/2addr v8, v11

    invoke-virtual {v3, v4, v2, v6, v8}, Landroid/graphics/RectF;->set(FFFF)V

    .line 506
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    const/4 v8, -0x1

    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setColor(I)V

    .line 507
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->map:Landroid/graphics/Bitmap;

    iget-object v3, v0, Lru/stalker/anomaly/HubViews$HubMap;->r:Landroid/graphics/RectF;

    iget-object v4, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v7, v3, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    const/high16 v2, 0x428c0000    # 70.0f

    .line 508
    invoke-direct {v0, v2}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v11

    .line 509
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    new-instance v20, Landroid/graphics/LinearGradient;

    iget-object v3, v0, Lru/stalker/anomaly/HubViews$HubMap;->r:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    iget-object v4, v0, Lru/stalker/anomaly/HubViews$HubMap;->r:Landroid/graphics/RectF;

    iget v4, v4, Landroid/graphics/RectF;->left:F

    add-float v23, v4, v11

    const v26, 0xb0b09

    sget-object v27, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v22, 0x0

    const/16 v24, 0x0

    const v25, -0xf4f4f7

    move/from16 v21, v3

    invoke-direct/range {v20 .. v27}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v3, v20

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 510
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->r:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->left:F

    const/high16 v12, 0x3f800000    # 1.0f

    sub-float/2addr v2, v12

    iget-object v3, v0, Lru/stalker/anomaly/HubViews$HubMap;->r:Landroid/graphics/RectF;

    iget v3, v3, Landroid/graphics/RectF;->left:F

    add-float v4, v3, v11

    iget-object v6, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 511
    iget-object v1, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    new-instance v20, Landroid/graphics/LinearGradient;

    iget-object v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->r:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->right:F

    sub-float v21, v2, v11

    iget-object v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->r:Landroid/graphics/RectF;

    iget v2, v2, Landroid/graphics/RectF;->right:F

    const v26, -0xf4f4f7

    sget-object v27, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const v25, 0xb0b09

    move/from16 v23, v2

    invoke-direct/range {v20 .. v27}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v2, v20

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 512
    iget-object v1, v0, Lru/stalker/anomaly/HubViews$HubMap;->r:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->right:F

    sub-float v2, v1, v11

    iget-object v1, v0, Lru/stalker/anomaly/HubViews$HubMap;->r:Landroid/graphics/RectF;

    iget v1, v1, Landroid/graphics/RectF;->right:F

    add-float v4, v1, v12

    iget-object v6, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move v4, v9

    move v9, v5

    .line 513
    iget-object v1, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    new-instance v20, Landroid/graphics/LinearGradient;

    const/high16 v11, 0x42200000    # 40.0f

    invoke-direct {v0, v11}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v24

    const v26, 0xb0b09

    sget-object v27, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v21, 0x0

    const/16 v23, 0x0

    const v25, -0x66f4f4f7

    invoke-direct/range {v20 .. v27}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v2, v20

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 514
    invoke-direct {v0, v11}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v5

    iget-object v6, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    const/4 v2, 0x0

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 515
    iget-object v1, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    new-instance v5, Landroid/graphics/LinearGradient;

    invoke-direct {v0, v11}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v2

    sub-float v2, v9, v2

    move v3, v11

    const v11, -0x66f4f4f7

    sget-object v12, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v6, 0x0

    move/from16 v16, v8

    const/4 v8, 0x0

    move/from16 v17, v10

    const v10, 0xb0b09

    move-object/from16 v19, v7

    move v7, v2

    move-object/from16 v2, v19

    const v19, -0xf4f4f7

    invoke-direct/range {v5 .. v12}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    move-object v6, v5

    move v5, v9

    invoke-virtual {v1, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 516
    invoke-direct {v0, v3}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v1

    sub-float v3, v5, v1

    iget-object v6, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    move-object v1, v2

    const/4 v2, 0x0

    move-object v10, v1

    move/from16 v7, v16

    move/from16 v9, v17

    move/from16 v11, v18

    move/from16 v8, v19

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 517
    iget-object v1, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v10}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 520
    iget-wide v1, v0, Lru/stalker/anomaly/HubViews$HubMap;->nextBolt:J

    cmp-long v1, v14, v1

    if-lez v1, :cond_7

    .line 521
    iput-wide v14, v0, Lru/stalker/anomaly/HubViews$HubMap;->boltAt:J

    .line 522
    iget-boolean v1, v0, Lru/stalker/anomaly/HubViews$HubMap;->emission:Z

    if-eqz v1, :cond_6

    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v1

    const-wide v16, 0x409c200000000000L    # 1800.0

    mul-double v1, v1, v16

    double-to-long v1, v1

    const-wide/16 v16, 0x384

    goto :goto_2

    :cond_6
    invoke-static {}, Ljava/lang/Math;->random()D

    move-result-wide v1

    const-wide v16, 0x40b7700000000000L    # 6000.0

    mul-double v1, v1, v16

    double-to-long v1, v1

    const-wide/16 v16, 0xdac

    :goto_2
    add-long v1, v1, v16

    add-long/2addr v1, v14

    iput-wide v1, v0, Lru/stalker/anomaly/HubViews$HubMap;->nextBolt:J

    .line 524
    :cond_7
    iget-wide v1, v0, Lru/stalker/anomaly/HubViews$HubMap;->boltAt:J

    sub-long v16, v14, v1

    const-wide/16 v18, 0x1c2

    cmp-long v3, v16, v18

    if-gez v3, :cond_8

    sub-long v1, v14, v1

    long-to-double v1, v1

    const-wide v16, 0x407c200000000000L    # 450.0

    div-double v1, v1, v16

    const-wide v16, 0x400921fb54442d18L    # Math.PI

    mul-double v1, v1, v16

    const-wide/high16 v16, 0x4008000000000000L    # 3.0

    mul-double v1, v1, v16

    invoke-static {v1, v2}, Ljava/lang/Math;->sin(D)D

    move-result-wide v1

    const-wide/16 v11, 0x0

    invoke-static {v11, v12, v1, v2}, Ljava/lang/Math;->max(DD)D

    move-result-wide v1

    double-to-float v1, v1

    goto :goto_3

    :cond_8
    move v1, v13

    :goto_3
    cmpl-float v2, v1, v13

    if-lez v2, :cond_9

    const v2, 0x3f5c28f6    # 0.86f

    .line 526
    invoke-direct {v0, v2}, Lru/stalker/anomaly/HubViews$HubMap;->sx(F)F

    move-result v20

    const v2, 0x3df5c28f    # 0.12f

    invoke-direct {v0, v2}, Lru/stalker/anomaly/HubViews$HubMap;->sy(F)F

    move-result v21

    .line 527
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    new-instance v19, Landroid/graphics/RadialGradient;

    const v3, 0x3e4ccccd    # 0.2f

    mul-float v22, v4, v3

    const/high16 v3, 0x42c00000    # 96.0f

    mul-float/2addr v1, v3

    float-to-int v1, v1

    shl-int/lit8 v1, v1, 0x18

    const v3, 0xff5040

    or-int v23, v1, v3

    const v24, 0xff5040

    sget-object v25, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v19 .. v25}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v1, v19

    invoke-virtual {v2, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/4 v3, 0x0

    .line 528
    iget-object v6, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    const/4 v2, 0x0

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 529
    iget-object v1, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v10}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 532
    :cond_9
    iget-boolean v1, v0, Lru/stalker/anomaly/HubViews$HubMap;->emission:Z

    if-eqz v1, :cond_a

    .line 533
    iget-object v1, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    new-instance v19, Landroid/graphics/RadialGradient;

    const v2, 0x3f59999a    # 0.85f

    invoke-direct {v0, v2}, Lru/stalker/anomaly/HubViews$HubMap;->sx(F)F

    move-result v20

    const v2, 0x3e19999a    # 0.15f

    invoke-direct {v0, v2}, Lru/stalker/anomaly/HubViews$HubMap;->sy(F)F

    move-result v21

    const v2, 0x3f666666    # 0.9f

    mul-float v22, v4, v2

    const v24, 0x30600808

    sget-object v25, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const v23, 0x66c01810

    invoke-direct/range {v19 .. v25}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v2, v19

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/4 v3, 0x0

    .line 534
    iget-object v6, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    const/4 v2, 0x0

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    move v11, v4

    move v12, v5

    .line 535
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v2, v10}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto :goto_4

    :cond_a
    move-object/from16 v1, p1

    move v11, v4

    move v12, v5

    :goto_4
    const-wide/16 v2, 0x1770

    .line 539
    rem-long v2, v14, v2

    long-to-float v2, v2

    const v3, 0x45bb8000    # 6000.0f

    div-float/2addr v2, v3

    const/high16 v3, 0x41c00000    # 24.0f

    invoke-direct {v0, v3}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v4

    mul-float/2addr v2, v4

    .line 540
    iget-object v4, v0, Lru/stalker/anomaly/HubViews$HubMap;->spots:Ljava/util/Map;

    invoke-interface {v4}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :goto_5
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    const v16, 0xffffff

    if-eqz v5, :cond_e

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/util/Map$Entry;

    move/from16 v20, v9

    .line 541
    iget-object v9, v0, Lru/stalker/anomaly/HubViews$HubMap;->owners:Ljava/util/Map;

    const/16 v21, 0x0

    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    invoke-interface {v9, v8}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Integer;

    if-nez v8, :cond_b

    move/from16 v9, v20

    const/4 v7, -0x1

    const v8, -0xf4f4f7

    goto :goto_5

    .line 543
    :cond_b
    invoke-interface {v5}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Lru/stalker/anomaly/HubViews$HubMap$Spot;

    move/from16 v22, v13

    .line 544
    iget v13, v9, Lru/stalker/anomaly/HubViews$HubMap$Spot;->x:F

    invoke-direct {v0, v13}, Lru/stalker/anomaly/HubViews$HubMap;->sx(F)F

    move-result v24

    iget v9, v9, Lru/stalker/anomaly/HubViews$HubMap$Spot;->y:F

    invoke-direct {v0, v9}, Lru/stalker/anomaly/HubViews$HubMap;->sy(F)F

    move-result v25

    const/high16 v9, 0x42480000    # 50.0f

    invoke-direct {v0, v9}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v26

    .line 545
    invoke-interface {v5}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    iget-object v9, v0, Lru/stalker/anomaly/HubViews$HubMap;->selected:Ljava/lang/String;

    invoke-virtual {v5, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v5

    .line 546
    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    and-int v8, v8, v16

    .line 547
    iget-object v9, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    new-instance v23, Landroid/graphics/RadialGradient;

    if-eqz v5, :cond_c

    const/high16 v13, -0x70000000

    goto :goto_6

    :cond_c
    const/high16 v13, 0x70000000

    :goto_6
    or-int/2addr v13, v8

    const/high16 v16, 0x38000000

    or-int v3, v8, v16

    filled-new-array {v13, v3, v8}, [I

    move-result-object v27

    const/4 v3, 0x3

    new-array v3, v3, [F

    fill-array-data v3, :array_0

    sget-object v29, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object/from16 v28, v3

    invoke-direct/range {v23 .. v29}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    move-object/from16 v7, v23

    move/from16 v3, v24

    move/from16 v13, v25

    move/from16 v6, v26

    invoke-virtual {v9, v7}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 549
    iget-object v7, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v13, v6, v7}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 550
    iget-object v7, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v7, v10}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 551
    iget-object v7, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    sget-object v9, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v7, v9}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 552
    iget-object v7, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    if-eqz v5, :cond_d

    const v5, 0x40266666    # 2.6f

    goto :goto_7

    :cond_d
    const/high16 v5, 0x40000000    # 2.0f

    :goto_7
    invoke-direct {v0, v5}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v5

    invoke-virtual {v7, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 553
    iget-object v5, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    const/high16 v7, -0x10000000

    or-int/2addr v7, v8

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setColor(I)V

    .line 554
    iget-object v5, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    new-instance v7, Landroid/graphics/DashPathEffect;

    const/high16 v8, 0x40e00000    # 7.0f

    invoke-direct {v0, v8}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v8

    const/high16 v9, 0x40a00000    # 5.0f

    invoke-direct {v0, v9}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v9

    const/4 v10, 0x2

    new-array v10, v10, [F

    aput v8, v10, v21

    aput v9, v10, v20

    invoke-direct {v7, v10, v2}, Landroid/graphics/DashPathEffect;-><init>([FF)V

    invoke-virtual {v5, v7}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    const v5, 0x3f47ae14    # 0.78f

    mul-float/2addr v5, v6

    .line 555
    iget-object v6, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v13, v5, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 556
    iget-object v3, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    const/4 v10, 0x0

    invoke-virtual {v3, v10}, Landroid/graphics/Paint;->setPathEffect(Landroid/graphics/PathEffect;)Landroid/graphics/PathEffect;

    .line 557
    iget-object v3, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    move/from16 v9, v20

    move/from16 v13, v22

    const/high16 v3, 0x41c00000    # 24.0f

    const/4 v7, -0x1

    const v8, -0xf4f4f7

    const/4 v10, 0x0

    goto/16 :goto_5

    :cond_e
    move/from16 v20, v9

    move/from16 v22, v13

    const/4 v10, 0x2

    const/16 v21, 0x0

    long-to-double v2, v14

    const-wide v4, 0x4080400000000000L    # 520.0

    div-double/2addr v2, v4

    .line 560
    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    const-wide/high16 v4, 0x3fe0000000000000L    # 0.5

    mul-double/2addr v2, v4

    add-double/2addr v2, v4

    double-to-float v7, v2

    .line 561
    iget-boolean v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->clanMode:Z

    if-eqz v2, :cond_12

    .line 563
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->spots:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_f
    :goto_8
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_12

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/anomaly/HubViews$HubMap$Spot;

    .line 564
    iget-object v4, v0, Lru/stalker/anomaly/HubViews$HubMap;->clans:Ljava/util/Map;

    iget-object v5, v3, Lru/stalker/anomaly/HubViews$HubMap$Spot;->key:Ljava/lang/String;

    invoke-interface {v4, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, [Ljava/lang/Object;

    if-nez v4, :cond_10

    goto :goto_8

    .line 566
    :cond_10
    iget v5, v3, Lru/stalker/anomaly/HubViews$HubMap$Spot;->x:F

    invoke-direct {v0, v5}, Lru/stalker/anomaly/HubViews$HubMap;->sx(F)F

    move-result v32

    iget v3, v3, Lru/stalker/anomaly/HubViews$HubMap$Spot;->y:F

    invoke-direct {v0, v3}, Lru/stalker/anomaly/HubViews$HubMap;->sy(F)F

    move-result v33

    const/high16 v3, 0x41c00000    # 24.0f

    invoke-direct {v0, v3}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v34

    add-float v5, v32, v34

    .line 567
    iget v6, v0, Lru/stalker/anomaly/HubViews$HubMap;->insetL:F

    cmpg-float v5, v5, v6

    if-ltz v5, :cond_f

    sub-float v5, v32, v34

    iget v6, v0, Lru/stalker/anomaly/HubViews$HubMap;->insetR:F

    sub-float v6, v11, v6

    cmpl-float v5, v5, v6

    if-lez v5, :cond_11

    goto :goto_8

    .line 568
    :cond_11
    aget-object v4, v4, v21

    check-cast v4, Ljava/lang/Integer;

    invoke-virtual {v4}, Ljava/lang/Integer;->intValue()I

    move-result v4

    and-int v4, v4, v16

    .line 569
    iget-object v5, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    new-instance v31, Landroid/graphics/RadialGradient;

    const/high16 v6, -0x78000000

    or-int/2addr v6, v4

    const/high16 v8, 0x40000000    # 2.0f

    or-int/2addr v8, v4

    filled-new-array {v6, v8, v4}, [I

    move-result-object v35

    const/4 v4, 0x3

    new-array v4, v4, [F

    fill-array-data v4, :array_1

    sget-object v37, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object/from16 v36, v4

    invoke-direct/range {v31 .. v37}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    move-object/from16 v9, v31

    move/from16 v4, v32

    move/from16 v6, v33

    move/from16 v8, v34

    invoke-virtual {v5, v9}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 570
    iget-object v5, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v6, v8, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 571
    iget-object v4, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    const/4 v5, 0x0

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto :goto_8

    .line 574
    :cond_12
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->tp:Landroid/text/TextPaint;

    sget-object v3, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 578
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->spots:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_13
    :goto_9
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1c

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/anomaly/HubViews$HubMap$Spot;

    .line 579
    iget-object v3, v2, Lru/stalker/anomaly/HubViews$HubMap$Spot;->people:Ljava/util/List;

    invoke-interface {v3}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_14

    iget-boolean v3, v0, Lru/stalker/anomaly/HubViews$HubMap;->clanMode:Z

    if-nez v3, :cond_14

    goto :goto_9

    .line 580
    :cond_14
    iget v3, v2, Lru/stalker/anomaly/HubViews$HubMap$Spot;->x:F

    invoke-direct {v0, v3}, Lru/stalker/anomaly/HubViews$HubMap;->sx(F)F

    move-result v9

    iget v3, v2, Lru/stalker/anomaly/HubViews$HubMap$Spot;->y:F

    invoke-direct {v0, v3}, Lru/stalker/anomaly/HubViews$HubMap;->sy(F)F

    move-result v13

    .line 581
    iget v3, v0, Lru/stalker/anomaly/HubViews$HubMap;->insetL:F

    cmpg-float v3, v9, v3

    if-ltz v3, :cond_13

    iget v3, v0, Lru/stalker/anomaly/HubViews$HubMap;->insetR:F

    sub-float v4, v11, v3

    cmpl-float v3, v9, v4

    if-gtz v3, :cond_13

    cmpg-float v3, v13, v22

    if-ltz v3, :cond_13

    cmpl-float v3, v13, v12

    if-lez v3, :cond_15

    goto :goto_9

    .line 582
    :cond_15
    iget-object v3, v0, Lru/stalker/anomaly/HubViews$HubMap;->clans:Ljava/util/Map;

    iget-object v2, v2, Lru/stalker/anomaly/HubViews$HubMap$Spot;->key:Ljava/lang/String;

    invoke-interface {v3, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    move-object v14, v2

    check-cast v14, [Ljava/lang/Object;

    if-nez v14, :cond_17

    .line 584
    iget-boolean v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->clanFlagsAll:Z

    if-eqz v2, :cond_16

    goto :goto_a

    :cond_16
    move/from16 v15, v21

    goto :goto_b

    :cond_17
    :goto_a
    move/from16 v15, v20

    :goto_b
    if-eqz v15, :cond_18

    const v2, 0x40733333    # 3.8f

    goto :goto_c

    :cond_18
    const v2, 0x4019999a    # 2.4f

    .line 585
    :goto_c
    invoke-direct {v0, v2}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v23

    .line 586
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    const/high16 v2, 0x42340000    # 45.0f

    .line 587
    invoke-virtual {v1, v2, v9, v13}, Landroid/graphics/Canvas;->rotate(FFF)V

    if-eqz v15, :cond_19

    .line 589
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    const v3, -0x2ff4f4f7

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    sub-float v2, v9, v23

    const v3, 0x3fcccccd    # 1.6f

    .line 590
    invoke-direct {v0, v3}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v4

    sub-float/2addr v2, v4

    sub-float v4, v13, v23

    invoke-direct {v0, v3}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v5

    sub-float/2addr v4, v5

    add-float v5, v9, v23

    invoke-direct {v0, v3}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v6

    add-float/2addr v5, v6

    add-float v6, v13, v23

    invoke-direct {v0, v3}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v3

    add-float/2addr v6, v3

    move v3, v4

    move v4, v5

    move v5, v6

    iget-object v6, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 592
    :cond_19
    iget-object v1, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    if-eqz v14, :cond_1a

    aget-object v2, v14, v21

    check-cast v2, Ljava/lang/Integer;

    invoke-virtual {v2}, Ljava/lang/Integer;->intValue()I

    move-result v2

    goto :goto_d

    :cond_1a
    if-eqz v15, :cond_1b

    const v2, -0x3f0f76cc

    goto :goto_d

    :cond_1b
    const v2, 0x55f08934

    :goto_d
    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    sub-float v2, v9, v23

    sub-float v3, v13, v23

    add-float v4, v9, v23

    add-float v5, v13, v23

    .line 593
    iget-object v6, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 594
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    goto/16 :goto_9

    .line 596
    :cond_1c
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->busy:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 597
    iget-boolean v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->clanMode:Z

    if-nez v2, :cond_1e

    iget-object v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->spots:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :cond_1d
    :goto_e
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_1e

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/anomaly/HubViews$HubMap$Spot;

    iget-object v4, v3, Lru/stalker/anomaly/HubViews$HubMap$Spot;->people:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1d

    iget-object v4, v0, Lru/stalker/anomaly/HubViews$HubMap;->busy:Ljava/util/List;

    invoke-interface {v4, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_e

    .line 598
    :cond_1e
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->busy:Ljava/util/List;

    new-instance v3, Lru/stalker/anomaly/HubViews$HubMap$$ExternalSyntheticLambda0;

    invoke-direct {v3}, Lru/stalker/anomaly/HubViews$HubMap$$ExternalSyntheticLambda0;-><init>()V

    invoke-static {v2, v3}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    .line 599
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->placed:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 600
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->keep:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->clear()V

    .line 601
    iget v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->keepTLw:F

    cmpl-float v2, v2, v22

    if-lez v2, :cond_1f

    iget-object v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->keep:Ljava/util/List;

    new-instance v3, Landroid/graphics/RectF;

    iget v4, v0, Lru/stalker/anomaly/HubViews$HubMap;->insetL:F

    iget v5, v0, Lru/stalker/anomaly/HubViews$HubMap;->keepTLw:F

    add-float/2addr v5, v4

    iget v6, v0, Lru/stalker/anomaly/HubViews$HubMap;->keepTLh:F

    move/from16 v8, v22

    invoke-direct {v3, v4, v8, v5, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_f

    :cond_1f
    move/from16 v8, v22

    .line 602
    :goto_f
    iget v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->keepTRw:F

    cmpl-float v2, v2, v8

    if-lez v2, :cond_20

    iget-object v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->keep:Ljava/util/List;

    new-instance v3, Landroid/graphics/RectF;

    iget v4, v0, Lru/stalker/anomaly/HubViews$HubMap;->insetR:F

    sub-float v5, v11, v4

    iget v6, v0, Lru/stalker/anomaly/HubViews$HubMap;->keepTRw:F

    sub-float/2addr v5, v6

    sub-float v4, v11, v4

    iget v6, v0, Lru/stalker/anomaly/HubViews$HubMap;->keepTRh:F

    invoke-direct {v3, v5, v8, v4, v6}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 603
    :cond_20
    iget v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->keepBh:F

    cmpl-float v2, v2, v8

    if-lez v2, :cond_21

    iget-object v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->keep:Ljava/util/List;

    new-instance v3, Landroid/graphics/RectF;

    iget v4, v0, Lru/stalker/anomaly/HubViews$HubMap;->insetL:F

    iget v5, v0, Lru/stalker/anomaly/HubViews$HubMap;->keepBh:F

    sub-float v5, v12, v5

    iget v6, v0, Lru/stalker/anomaly/HubViews$HubMap;->insetR:F

    sub-float v6, v11, v6

    invoke-direct {v3, v4, v5, v6, v12}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 604
    :cond_21
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->busy:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_10
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_22

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/anomaly/HubViews$HubMap$Spot;

    move/from16 v4, v21

    iput-boolean v4, v3, Lru/stalker/anomaly/HubViews$HubMap$Spot;->shown:Z

    goto :goto_10

    .line 605
    :cond_22
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->busy:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_11
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v9, 0x4

    const/16 v13, 0xa

    const/high16 v15, 0x41300000    # 11.0f

    if-eqz v3, :cond_2e

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/anomaly/HubViews$HubMap$Spot;

    .line 606
    iget v4, v3, Lru/stalker/anomaly/HubViews$HubMap$Spot;->x:F

    invoke-direct {v0, v4}, Lru/stalker/anomaly/HubViews$HubMap;->sx(F)F

    move-result v27

    iget v4, v3, Lru/stalker/anomaly/HubViews$HubMap$Spot;->y:F

    invoke-direct {v0, v4}, Lru/stalker/anomaly/HubViews$HubMap;->sy(F)F

    move-result v28

    .line 607
    iget-object v4, v3, Lru/stalker/anomaly/HubViews$HubMap$Spot;->people:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->size()I

    move-result v4

    iget-object v5, v3, Lru/stalker/anomaly/HubViews$HubMap$Spot;->game:Ljava/lang/String;

    invoke-static {v5}, Lru/stalker/anomaly/HubViews;->gameColor(Ljava/lang/String;)I

    move-result v5

    if-lt v4, v13, :cond_23

    const/high16 v8, 0x41700000    # 15.0f

    goto :goto_12

    :cond_23
    if-lt v4, v9, :cond_24

    const/high16 v8, 0x41500000    # 13.0f

    goto :goto_12

    :cond_24
    move v8, v15

    .line 608
    :goto_12
    invoke-direct {v0, v8}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v6

    sub-float v8, v27, v6

    .line 610
    iget v9, v0, Lru/stalker/anomaly/HubViews$HubMap;->insetL:F

    cmpg-float v9, v8, v9

    if-ltz v9, :cond_2d

    add-float v9, v27, v6

    iget v13, v0, Lru/stalker/anomaly/HubViews$HubMap;->insetR:F

    sub-float v13, v11, v13

    cmpl-float v13, v9, v13

    if-gtz v13, :cond_2d

    sub-float v13, v28, v6

    const/16 v22, 0x0

    cmpg-float v14, v13, v22

    if-ltz v14, :cond_2d

    add-float v14, v28, v6

    cmpl-float v15, v14, v12

    if-lez v15, :cond_25

    goto :goto_11

    .line 612
    :cond_25
    iget-object v15, v0, Lru/stalker/anomaly/HubViews$HubMap;->keep:Ljava/util/List;

    invoke-interface {v15}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v15

    :goto_13
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v23

    if-eqz v23, :cond_27

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v23

    move-object/from16 v10, v23

    check-cast v10, Landroid/graphics/RectF;

    invoke-virtual {v10, v8, v13, v9, v14}, Landroid/graphics/RectF;->intersects(FFFF)Z

    move-result v10

    if-eqz v10, :cond_26

    const/4 v10, 0x2

    goto :goto_11

    :cond_26
    const/4 v10, 0x2

    goto :goto_13

    :cond_27
    move/from16 v10, v20

    .line 614
    iput-boolean v10, v3, Lru/stalker/anomaly/HubViews$HubMap$Spot;->shown:Z

    .line 615
    iget-object v10, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    new-instance v26, Landroid/graphics/RadialGradient;

    const v15, 0x40133333    # 2.3f

    mul-float v29, v6, v15

    and-int v31, v5, v16

    const/high16 v15, 0x42400000    # 48.0f

    mul-float/2addr v15, v7

    const/high16 v23, 0x42800000    # 64.0f

    add-float v15, v15, v23

    float-to-int v15, v15

    shl-int/lit8 v15, v15, 0x18

    or-int v30, v31, v15

    sget-object v32, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v26 .. v32}, Landroid/graphics/RadialGradient;-><init>(FFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v15, v26

    move/from16 v26, v8

    move-object v8, v15

    move-object/from16 v23, v2

    move/from16 v15, v27

    move/from16 v2, v28

    move/from16 v27, v9

    move/from16 v9, v29

    invoke-virtual {v10, v8}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 616
    iget-object v8, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v15, v2, v9, v8}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 617
    iget-object v8, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    const/4 v10, 0x0

    invoke-virtual {v8, v10}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 618
    iget-object v8, v0, Lru/stalker/anomaly/HubViews$HubMap;->clans:Ljava/util/Map;

    iget-object v9, v3, Lru/stalker/anomaly/HubViews$HubMap$Spot;->key:Ljava/lang/String;

    invoke-interface {v8, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, [Ljava/lang/Object;

    .line 619
    iget-object v9, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    const v10, -0xf4f4f7

    invoke-virtual {v9, v10}, Landroid/graphics/Paint;->setColor(I)V

    if-eqz v8, :cond_28

    const v9, 0x40accccd    # 5.4f

    goto :goto_14

    :cond_28
    const v9, 0x400ccccd    # 2.2f

    .line 620
    :goto_14
    invoke-direct {v0, v9}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v9

    add-float/2addr v9, v6

    iget-object v10, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v15, v2, v9, v10}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    if-eqz v8, :cond_29

    .line 623
    iget-object v9, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    sget-object v10, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v9, v10}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 624
    iget-object v9, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    const v10, 0x4019999a    # 2.4f

    invoke-direct {v0, v10}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v10

    invoke-virtual {v9, v10}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 625
    iget-object v9, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    const/16 v21, 0x0

    aget-object v8, v8, v21

    check-cast v8, Ljava/lang/Integer;

    invoke-virtual {v8}, Ljava/lang/Integer;->intValue()I

    move-result v8

    invoke-virtual {v9, v8}, Landroid/graphics/Paint;->setColor(I)V

    const v8, 0x4059999a    # 3.4f

    .line 626
    invoke-direct {v0, v8}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v8

    add-float/2addr v8, v6

    iget-object v9, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v15, v2, v8, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 627
    iget-object v8, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    sget-object v9, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v8, v9}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    goto :goto_15

    :cond_29
    const/16 v21, 0x0

    .line 629
    :goto_15
    iget-object v8, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v8, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 630
    iget-object v5, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v15, v2, v6, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 631
    iget-object v5, v0, Lru/stalker/anomaly/HubViews$HubMap;->pressed:Lru/stalker/anomaly/HubViews$HubMap$Spot;

    if-ne v3, v5, :cond_2a

    .line 632
    iget-object v3, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 633
    iget-object v3, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    const/high16 v5, 0x40000000    # 2.0f

    invoke-direct {v0, v5}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v8

    invoke-virtual {v3, v8}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 634
    iget-object v3, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    const/4 v5, -0x1

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v3, 0x40600000    # 3.5f

    .line 635
    invoke-direct {v0, v3}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v3

    add-float/2addr v6, v3

    iget-object v3, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v15, v2, v6, v3}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 636
    iget-object v3, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    goto :goto_16

    :cond_2a
    const/4 v5, -0x1

    :goto_16
    const/16 v3, 0x63

    if-le v4, v3, :cond_2b

    .line 638
    const-string v3, "99+"

    goto :goto_17

    :cond_2b
    invoke-static {v4}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    .line 639
    :goto_17
    iget-object v6, v0, Lru/stalker/anomaly/HubViews$HubMap;->tp:Landroid/text/TextPaint;

    const/16 v8, 0x63

    if-le v4, v8, :cond_2c

    const/high16 v4, 0x41200000    # 10.0f

    goto :goto_18

    :cond_2c
    const/high16 v4, 0x41480000    # 12.5f

    :goto_18
    invoke-direct {v0, v4}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v4

    invoke-virtual {v6, v4}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 640
    iget-object v4, v0, Lru/stalker/anomaly/HubViews$HubMap;->tp:Landroid/text/TextPaint;

    sget-object v6, Landroid/graphics/Paint$Align;->CENTER:Landroid/graphics/Paint$Align;

    invoke-virtual {v4, v6}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 641
    iget-object v4, v0, Lru/stalker/anomaly/HubViews$HubMap;->tp:Landroid/text/TextPaint;

    const v10, -0xf4f4f7

    invoke-virtual {v4, v10}, Landroid/text/TextPaint;->setColor(I)V

    .line 642
    iget-object v4, v0, Lru/stalker/anomaly/HubViews$HubMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v4}, Landroid/text/TextPaint;->descent()F

    move-result v4

    iget-object v6, v0, Lru/stalker/anomaly/HubViews$HubMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v6}, Landroid/text/TextPaint;->ascent()F

    move-result v6

    add-float/2addr v4, v6

    const/high16 v6, 0x40000000    # 2.0f

    div-float/2addr v4, v6

    sub-float/2addr v2, v4

    iget-object v4, v0, Lru/stalker/anomaly/HubViews$HubMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v3, v15, v2, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 643
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->tp:Landroid/text/TextPaint;

    sget-object v3, Landroid/graphics/Paint$Align;->LEFT:Landroid/graphics/Paint$Align;

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTextAlign(Landroid/graphics/Paint$Align;)V

    .line 644
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->placed:Ljava/util/List;

    new-instance v3, Landroid/graphics/RectF;

    invoke-direct {v0, v6}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v4

    sub-float v8, v26, v4

    invoke-direct {v0, v6}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v4

    sub-float/2addr v13, v4

    invoke-direct {v0, v6}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v4

    add-float v9, v27, v4

    invoke-direct {v0, v6}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v4

    add-float/2addr v14, v4

    invoke-direct {v3, v8, v13, v9, v14}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    move-object/from16 v2, v23

    goto :goto_19

    :cond_2d
    const/16 v21, 0x0

    :goto_19
    const/4 v10, 0x2

    const/16 v20, 0x1

    goto/16 :goto_11

    :cond_2e
    const/16 v21, 0x0

    .line 647
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->selected:Ljava/lang/String;

    invoke-virtual {v0, v2}, Lru/stalker/anomaly/HubViews$HubMap;->spotByKey(Ljava/lang/String;)Lru/stalker/anomaly/HubViews$HubMap$Spot;

    move-result-object v2

    const/high16 v10, 0x40c00000    # 6.0f

    if-eqz v2, :cond_32

    .line 649
    iget v3, v2, Lru/stalker/anomaly/HubViews$HubMap$Spot;->x:F

    invoke-direct {v0, v3}, Lru/stalker/anomaly/HubViews$HubMap;->sx(F)F

    move-result v3

    iget v4, v2, Lru/stalker/anomaly/HubViews$HubMap$Spot;->y:F

    invoke-direct {v0, v4}, Lru/stalker/anomaly/HubViews$HubMap;->sy(F)F

    move-result v4

    .line 650
    iget-object v2, v2, Lru/stalker/anomaly/HubViews$HubMap$Spot;->people:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v2

    if-nez v2, :cond_2f

    const/high16 v5, 0x40e00000    # 7.0f

    .line 651
    invoke-direct {v0, v5}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v2

    goto :goto_1b

    :cond_2f
    if-lt v2, v13, :cond_30

    const/high16 v2, 0x41700000    # 15.0f

    goto :goto_1a

    :cond_30
    if-lt v2, v9, :cond_31

    const/high16 v2, 0x41500000    # 13.0f

    goto :goto_1a

    :cond_31
    move v2, v15

    :goto_1a
    invoke-direct {v0, v2}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v2

    invoke-direct {v0, v10}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v5

    add-float/2addr v2, v5

    :goto_1b
    const/high16 v5, 0x40400000    # 3.0f

    invoke-direct {v0, v5}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v5

    mul-float/2addr v5, v7

    add-float/2addr v2, v5

    .line 652
    iget-object v5, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 653
    iget-object v5, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    const/high16 v6, 0x40000000    # 2.0f

    invoke-direct {v0, v6}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v8

    invoke-virtual {v5, v8}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 654
    iget-object v5, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    const/16 v6, -0xb28

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 655
    iget-object v5, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    invoke-direct {v0, v10}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v6

    const v8, -0x54981

    const/4 v14, 0x0

    invoke-virtual {v5, v6, v14, v14, v8}, Landroid/graphics/Paint;->setShadowLayer(FFFI)V

    .line 656
    iget-object v5, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v3, v4, v2, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 657
    iget-object v5, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v5}, Landroid/graphics/Paint;->clearShadowLayer()V

    const/high16 v5, 0x40400000    # 3.0f

    .line 658
    invoke-direct {v0, v5}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v5

    add-float v8, v2, v5

    const/high16 v5, 0x41100000    # 9.0f

    invoke-direct {v0, v5}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v5

    add-float v14, v2, v5

    sub-float v2, v3, v14

    move v5, v3

    move v3, v4

    sub-float v4, v5, v8

    .line 659
    iget-object v6, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    move/from16 v19, v5

    move v5, v3

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-float v2, v19, v8

    add-float v4, v19, v14

    .line 660
    iget-object v6, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move/from16 v23, v3

    sub-float v3, v23, v14

    sub-float v5, v23, v8

    .line 661
    iget-object v6, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    move/from16 v4, v19

    move/from16 v2, v19

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-float v3, v23, v8

    add-float v5, v23, v14

    .line 662
    iget-object v6, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    move v4, v2

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 663
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 666
    :cond_32
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->placed:Ljava/util/List;

    iget-object v3, v0, Lru/stalker/anomaly/HubViews$HubMap;->keep:Ljava/util/List;

    invoke-interface {v2, v3}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 667
    invoke-direct {v0, v1, v11, v12, v7}, Lru/stalker/anomaly/HubViews$HubMap;->drawClans(Landroid/graphics/Canvas;FFF)V

    .line 668
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->tp:Landroid/text/TextPaint;

    sget-object v3, Lru/stalker/anomaly/SocialArt;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 669
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->tp:Landroid/text/TextPaint;

    invoke-direct {v0, v15}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 670
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->tp:Landroid/text/TextPaint;

    const v3, 0x3da3d70a    # 0.08f

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 671
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->named:Ljava/util/Set;

    invoke-interface {v2}, Ljava/util/Set;->clear()V

    .line 673
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->busy:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move/from16 v4, v21

    :goto_1c
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_3f

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/anomaly/HubViews$HubMap$Spot;

    .line 674
    iget-boolean v5, v3, Lru/stalker/anomaly/HubViews$HubMap$Spot;->shown:Z

    if-nez v5, :cond_33

    goto :goto_1c

    .line 675
    :cond_33
    iget v5, v3, Lru/stalker/anomaly/HubViews$HubMap$Spot;->x:F

    invoke-direct {v0, v5}, Lru/stalker/anomaly/HubViews$HubMap;->sx(F)F

    move-result v5

    iget v6, v3, Lru/stalker/anomaly/HubViews$HubMap$Spot;->y:F

    invoke-direct {v0, v6}, Lru/stalker/anomaly/HubViews$HubMap;->sy(F)F

    move-result v6

    .line 676
    iget-object v7, v3, Lru/stalker/anomaly/HubViews$HubMap$Spot;->people:Ljava/util/List;

    invoke-interface {v7}, Ljava/util/List;->size()I

    move-result v7

    if-lt v7, v13, :cond_34

    const/high16 v7, 0x41700000    # 15.0f

    goto :goto_1d

    :cond_34
    if-lt v7, v9, :cond_35

    const/high16 v7, 0x41500000    # 13.0f

    goto :goto_1d

    :cond_35
    move v7, v15

    .line 677
    :goto_1d
    invoke-direct {v0, v7}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v7

    add-int/lit8 v8, v4, 0x1

    .line 679
    iget-object v3, v3, Lru/stalker/anomaly/HubViews$HubMap$Spot;->name:Ljava/lang/String;

    invoke-static {}, Lru/stalker/anomaly/HubViews;->-$$Nest$sfgetRU()Ljava/util/Locale;

    move-result-object v14

    invoke-virtual {v3, v14}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    .line 681
    iget-object v14, v0, Lru/stalker/anomaly/HubViews$HubMap;->named:Ljava/util/Set;

    invoke-interface {v14, v3}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_36

    move-object/from16 v28, v2

    move v4, v10

    :goto_1e
    const/4 v9, 0x1

    goto/16 :goto_24

    .line 682
    :cond_36
    iget-object v14, v0, Lru/stalker/anomaly/HubViews$HubMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v14, v3}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v14

    const/high16 v9, 0x41400000    # 12.0f

    invoke-direct {v0, v9}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v9

    add-float/2addr v14, v9

    const/high16 v9, 0x41880000    # 17.0f

    invoke-direct {v0, v9}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v9

    move/from16 v13, v21

    const/4 v15, 0x0

    :goto_1f
    const/4 v10, 0x2

    if-ge v13, v10, :cond_3c

    if-nez v15, :cond_3c

    if-nez v13, :cond_37

    add-float v10, v6, v7

    move-object/from16 v28, v2

    const/high16 v2, 0x40800000    # 4.0f

    .line 685
    invoke-direct {v0, v2}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v2

    add-float/2addr v10, v2

    goto :goto_20

    :cond_37
    move-object/from16 v28, v2

    sub-float v2, v6, v7

    const/high16 v10, 0x40800000    # 4.0f

    invoke-direct {v0, v10}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v10

    sub-float/2addr v2, v10

    sub-float v10, v2, v9

    .line 686
    :goto_20
    new-instance v2, Landroid/graphics/RectF;

    const/high16 v18, 0x40000000    # 2.0f

    div-float v29, v14, v18

    move/from16 v30, v5

    sub-float v5, v30, v29

    move/from16 v31, v6

    add-float v6, v30, v29

    move/from16 v29, v7

    add-float v7, v10, v9

    invoke-direct {v2, v5, v10, v6, v7}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 687
    iget v5, v2, Landroid/graphics/RectF;->left:F

    iget v6, v0, Lru/stalker/anomaly/HubViews$HubMap;->insetL:F

    cmpg-float v5, v5, v6

    if-ltz v5, :cond_3b

    iget v5, v2, Landroid/graphics/RectF;->right:F

    iget v6, v0, Lru/stalker/anomaly/HubViews$HubMap;->insetR:F

    sub-float v6, v11, v6

    cmpl-float v5, v5, v6

    if-gtz v5, :cond_3b

    iget v5, v2, Landroid/graphics/RectF;->top:F

    const/16 v22, 0x0

    cmpg-float v5, v5, v22

    if-ltz v5, :cond_3b

    iget v5, v2, Landroid/graphics/RectF;->bottom:F

    cmpl-float v5, v5, v12

    if-lez v5, :cond_38

    goto :goto_22

    :cond_38
    move/from16 v5, v21

    const/4 v10, 0x1

    .line 690
    :goto_21
    iget-object v6, v0, Lru/stalker/anomaly/HubViews$HubMap;->placed:Ljava/util/List;

    invoke-interface {v6}, Ljava/util/List;->size()I

    move-result v6

    if-ge v5, v6, :cond_3a

    if-eqz v10, :cond_3a

    if-eq v5, v4, :cond_39

    iget-object v6, v0, Lru/stalker/anomaly/HubViews$HubMap;->placed:Ljava/util/List;

    invoke-interface {v6, v5}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Landroid/graphics/RectF;

    invoke-static {v6, v2}, Landroid/graphics/RectF;->intersects(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    move-result v6

    if-eqz v6, :cond_39

    move/from16 v10, v21

    :cond_39
    add-int/lit8 v5, v5, 0x1

    goto :goto_21

    :cond_3a
    if-eqz v10, :cond_3b

    move-object v15, v2

    :cond_3b
    :goto_22
    add-int/lit8 v13, v13, 0x1

    move-object/from16 v2, v28

    move/from16 v7, v29

    move/from16 v5, v30

    move/from16 v6, v31

    goto/16 :goto_1f

    :cond_3c
    move-object/from16 v28, v2

    if-nez v15, :cond_3d

    const/high16 v4, 0x40c00000    # 6.0f

    goto/16 :goto_1e

    .line 694
    :cond_3d
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->placed:Ljava/util/List;

    invoke-interface {v2, v15}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 695
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    const v4, -0x27f4f4f7

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v18, 0x40000000    # 2.0f

    div-float v9, v9, v18

    .line 696
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v15, v9, v9, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 697
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->tp:Landroid/text/TextPaint;

    const/4 v9, 0x1

    if-ne v8, v9, :cond_3e

    const v4, -0x54981

    goto :goto_23

    :cond_3e
    const v4, -0x12192e

    :goto_23
    invoke-virtual {v2, v4}, Landroid/text/TextPaint;->setColor(I)V

    .line 698
    iget v2, v15, Landroid/graphics/RectF;->left:F

    const/high16 v4, 0x40c00000    # 6.0f

    invoke-direct {v0, v4}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v5

    add-float/2addr v2, v5

    invoke-virtual {v15}, Landroid/graphics/RectF;->centerY()F

    move-result v5

    iget-object v6, v0, Lru/stalker/anomaly/HubViews$HubMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v6}, Landroid/text/TextPaint;->descent()F

    move-result v6

    iget-object v7, v0, Lru/stalker/anomaly/HubViews$HubMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v7}, Landroid/text/TextPaint;->ascent()F

    move-result v7

    add-float/2addr v6, v7

    const/high16 v18, 0x40000000    # 2.0f

    div-float v6, v6, v18

    sub-float/2addr v5, v6

    iget-object v6, v0, Lru/stalker/anomaly/HubViews$HubMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v3, v2, v5, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    :goto_24
    move v10, v4

    move v4, v8

    move-object/from16 v2, v28

    const/4 v9, 0x4

    const/16 v13, 0xa

    const/high16 v15, 0x41300000    # 11.0f

    goto/16 :goto_1c

    :cond_3f
    const/4 v9, 0x1

    .line 701
    iget-boolean v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->clanFlagsAll:Z

    if-nez v2, :cond_40

    iget-boolean v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->clanMode:Z

    if-eqz v2, :cond_4d

    .line 702
    :cond_40
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->tp:Landroid/text/TextPaint;

    const/high16 v3, 0x41180000    # 9.5f

    invoke-direct {v0, v3}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v3

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setTextSize(F)V

    .line 703
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->tp:Landroid/text/TextPaint;

    const v3, 0x3d75c28f    # 0.06f

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 704
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->spots:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_25
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_4d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/anomaly/HubViews$HubMap$Spot;

    .line 705
    iget-object v4, v3, Lru/stalker/anomaly/HubViews$HubMap$Spot;->people:Ljava/util/List;

    invoke-interface {v4}, Ljava/util/List;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_41

    iget-boolean v4, v0, Lru/stalker/anomaly/HubViews$HubMap;->clanMode:Z

    if-nez v4, :cond_41

    goto :goto_25

    .line 706
    :cond_41
    iget v4, v3, Lru/stalker/anomaly/HubViews$HubMap$Spot;->x:F

    invoke-direct {v0, v4}, Lru/stalker/anomaly/HubViews$HubMap;->sx(F)F

    move-result v4

    iget v5, v3, Lru/stalker/anomaly/HubViews$HubMap$Spot;->y:F

    invoke-direct {v0, v5}, Lru/stalker/anomaly/HubViews$HubMap;->sy(F)F

    move-result v5

    .line 707
    iget v6, v0, Lru/stalker/anomaly/HubViews$HubMap;->insetL:F

    cmpg-float v6, v4, v6

    if-ltz v6, :cond_4c

    iget v6, v0, Lru/stalker/anomaly/HubViews$HubMap;->insetR:F

    sub-float v6, v11, v6

    cmpl-float v6, v4, v6

    if-gtz v6, :cond_4c

    const/16 v22, 0x0

    cmpg-float v6, v5, v22

    if-ltz v6, :cond_4c

    cmpl-float v6, v5, v12

    if-lez v6, :cond_42

    goto :goto_25

    .line 708
    :cond_42
    iget-object v6, v3, Lru/stalker/anomaly/HubViews$HubMap$Spot;->name:Ljava/lang/String;

    invoke-static {}, Lru/stalker/anomaly/HubViews;->-$$Nest$sfgetRU()Ljava/util/Locale;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->toUpperCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v6

    .line 709
    iget-object v7, v0, Lru/stalker/anomaly/HubViews$HubMap;->named:Ljava/util/Set;

    invoke-interface {v7, v6}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_43

    goto :goto_25

    .line 710
    :cond_43
    iget-object v7, v0, Lru/stalker/anomaly/HubViews$HubMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v7, v6}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v7

    const/high16 v8, 0x41200000    # 10.0f

    invoke-direct {v0, v8}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v8

    add-float/2addr v7, v8

    const/high16 v8, 0x41700000    # 15.0f

    invoke-direct {v0, v8}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v10

    move/from16 v13, v21

    const/4 v14, 0x0

    :goto_26
    const/4 v15, 0x2

    if-ge v13, v15, :cond_49

    if-nez v14, :cond_49

    const/high16 v8, 0x40e00000    # 7.0f

    .line 713
    invoke-direct {v0, v8}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v16

    if-nez v13, :cond_44

    add-float v16, v5, v16

    goto :goto_27

    :cond_44
    sub-float v16, v5, v16

    sub-float v16, v16, v10

    :goto_27
    move/from16 v8, v16

    .line 714
    new-instance v9, Landroid/graphics/RectF;

    const/high16 v18, 0x40000000    # 2.0f

    div-float v16, v7, v18

    sub-float v15, v4, v16

    move-object/from16 v19, v2

    add-float v2, v4, v16

    move/from16 v16, v4

    add-float v4, v8, v10

    invoke-direct {v9, v15, v8, v2, v4}, Landroid/graphics/RectF;-><init>(FFFF)V

    .line 715
    iget v2, v9, Landroid/graphics/RectF;->left:F

    iget v4, v0, Lru/stalker/anomaly/HubViews$HubMap;->insetL:F

    cmpg-float v2, v2, v4

    if-ltz v2, :cond_48

    iget v2, v9, Landroid/graphics/RectF;->right:F

    iget v4, v0, Lru/stalker/anomaly/HubViews$HubMap;->insetR:F

    sub-float v4, v11, v4

    cmpl-float v2, v2, v4

    if-gtz v2, :cond_48

    iget v2, v9, Landroid/graphics/RectF;->top:F

    const/16 v22, 0x0

    cmpg-float v2, v2, v22

    if-ltz v2, :cond_48

    iget v2, v9, Landroid/graphics/RectF;->bottom:F

    cmpl-float v2, v2, v12

    if-lez v2, :cond_45

    goto :goto_29

    :cond_45
    move/from16 v4, v21

    const/4 v2, 0x1

    .line 717
    :goto_28
    iget-object v8, v0, Lru/stalker/anomaly/HubViews$HubMap;->placed:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    if-ge v4, v8, :cond_47

    if-eqz v2, :cond_47

    iget-object v8, v0, Lru/stalker/anomaly/HubViews$HubMap;->placed:Ljava/util/List;

    invoke-interface {v8, v4}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Landroid/graphics/RectF;

    invoke-static {v8, v9}, Landroid/graphics/RectF;->intersects(Landroid/graphics/RectF;Landroid/graphics/RectF;)Z

    move-result v8

    if-eqz v8, :cond_46

    move/from16 v2, v21

    :cond_46
    add-int/lit8 v4, v4, 0x1

    goto :goto_28

    :cond_47
    if-eqz v2, :cond_48

    move-object v14, v9

    :cond_48
    :goto_29
    add-int/lit8 v13, v13, 0x1

    move/from16 v4, v16

    move-object/from16 v2, v19

    const/high16 v8, 0x41700000    # 15.0f

    const/4 v9, 0x1

    goto :goto_26

    :cond_49
    move-object/from16 v19, v2

    if-nez v14, :cond_4a

    :goto_2a
    move-object/from16 v2, v19

    const/4 v9, 0x1

    goto/16 :goto_25

    .line 721
    :cond_4a
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->named:Ljava/util/Set;

    invoke-interface {v2, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 722
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->placed:Ljava/util/List;

    invoke-interface {v2, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 723
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    const v4, -0x47f4f4f7

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    const/high16 v18, 0x40000000    # 2.0f

    div-float v10, v10, v18

    .line 724
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->p:Landroid/graphics/Paint;

    invoke-virtual {v1, v14, v10, v10, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 725
    iget-object v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->clans:Ljava/util/Map;

    iget-object v3, v3, Lru/stalker/anomaly/HubViews$HubMap$Spot;->key:Ljava/lang/String;

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, [Ljava/lang/Object;

    .line 726
    iget-object v3, v0, Lru/stalker/anomaly/HubViews$HubMap;->tp:Landroid/text/TextPaint;

    if-eqz v2, :cond_4b

    const v2, -0x262e46

    goto :goto_2b

    :cond_4b
    const v2, -0x5b6176

    :goto_2b
    invoke-virtual {v3, v2}, Landroid/text/TextPaint;->setColor(I)V

    .line 727
    iget v2, v14, Landroid/graphics/RectF;->left:F

    const/high16 v3, 0x40a00000    # 5.0f

    invoke-direct {v0, v3}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v3

    add-float/2addr v2, v3

    invoke-virtual {v14}, Landroid/graphics/RectF;->centerY()F

    move-result v3

    iget-object v4, v0, Lru/stalker/anomaly/HubViews$HubMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v4}, Landroid/text/TextPaint;->descent()F

    move-result v4

    iget-object v5, v0, Lru/stalker/anomaly/HubViews$HubMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v5}, Landroid/text/TextPaint;->ascent()F

    move-result v5

    add-float/2addr v4, v5

    const/high16 v18, 0x40000000    # 2.0f

    div-float v4, v4, v18

    sub-float/2addr v3, v4

    iget-object v4, v0, Lru/stalker/anomaly/HubViews$HubMap;->tp:Landroid/text/TextPaint;

    invoke-virtual {v1, v6, v2, v3, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    goto :goto_2a

    :cond_4c
    const/high16 v18, 0x40000000    # 2.0f

    goto/16 :goto_25

    .line 730
    :cond_4d
    iget-object v1, v0, Lru/stalker/anomaly/HubViews$HubMap;->tp:Landroid/text/TextPaint;

    const/4 v14, 0x0

    invoke-virtual {v1, v14}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 731
    iget v1, v0, Lru/stalker/anomaly/HubViews$HubMap;->offX:F

    iget v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->lastOffX:F

    cmpl-float v2, v1, v2

    if-nez v2, :cond_4e

    iget v2, v0, Lru/stalker/anomaly/HubViews$HubMap;->offY:F

    iget v3, v0, Lru/stalker/anomaly/HubViews$HubMap;->lastOffY:F

    cmpl-float v2, v2, v3

    if-eqz v2, :cond_4f

    .line 732
    :cond_4e
    iput v1, v0, Lru/stalker/anomaly/HubViews$HubMap;->lastOffX:F

    .line 733
    iget v1, v0, Lru/stalker/anomaly/HubViews$HubMap;->offY:F

    iput v1, v0, Lru/stalker/anomaly/HubViews$HubMap;->lastOffY:F

    .line 734
    iget-object v1, v0, Lru/stalker/anomaly/HubViews$HubMap;->onPan:Ljava/lang/Runnable;

    if-eqz v1, :cond_4f

    invoke-virtual {v0, v1}, Lru/stalker/anomaly/HubViews$HubMap;->post(Ljava/lang/Runnable;)Z

    .line 737
    :cond_4f
    invoke-virtual {v0}, Lru/stalker/anomaly/HubViews$HubMap;->isShown()Z

    move-result v1

    if-eqz v1, :cond_50

    const-wide/16 v1, 0x21

    invoke-virtual {v0, v1, v2}, Lru/stalker/anomaly/HubViews$HubMap;->postInvalidateDelayed(J)V

    :cond_50
    :goto_2c
    return-void

    :array_0
    .array-data 4
        0x0
        0x3f333333    # 0.7f
        0x3f800000    # 1.0f
    .end array-data

    :array_1
    .array-data 4
        0x0
        0x3f266666    # 0.65f
        0x3f800000    # 1.0f
    .end array-data
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 5

    .line 435
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getAction()I

    move-result v0

    const/4 v1, 0x1

    if-eqz v0, :cond_8

    const/4 v2, 0x0

    if-eq v0, v1, :cond_4

    const/4 v3, 0x2

    if-eq v0, v3, :cond_1

    const/4 v3, 0x3

    if-eq v0, v3, :cond_0

    goto/16 :goto_2

    .line 457
    :cond_0
    iput-object v2, p0, Lru/stalker/anomaly/HubViews$HubMap;->pressed:Lru/stalker/anomaly/HubViews$HubMap$Spot;

    goto/16 :goto_2

    .line 443
    :cond_1
    iget-boolean v0, p0, Lru/stalker/anomaly/HubViews$HubMap;->dragging:Z

    if-nez v0, :cond_2

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iget v2, p0, Lru/stalker/anomaly/HubViews$HubMap;->downX:F

    sub-float/2addr v0, v2

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    const/high16 v2, 0x41000000    # 8.0f

    invoke-direct {p0, v2}, Lru/stalker/anomaly/HubViews$HubMap;->px(F)F

    move-result v2

    cmpl-float v0, v0, v2

    if-lez v0, :cond_2

    iput-boolean v1, p0, Lru/stalker/anomaly/HubViews$HubMap;->userPanned:Z

    iput-boolean v1, p0, Lru/stalker/anomaly/HubViews$HubMap;->dragging:Z

    .line 444
    :cond_2
    iget-boolean v0, p0, Lru/stalker/anomaly/HubViews$HubMap;->dragging:Z

    if-eqz v0, :cond_3

    .line 445
    iget v0, p0, Lru/stalker/anomaly/HubViews$HubMap;->pan:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v2

    iget v3, p0, Lru/stalker/anomaly/HubViews$HubMap;->lastX:F

    sub-float/2addr v2, v3

    add-float/2addr v0, v2

    iput v0, p0, Lru/stalker/anomaly/HubViews$HubMap;->pan:F

    .line 446
    invoke-virtual {p0}, Lru/stalker/anomaly/HubViews$HubMap;->invalidate()V

    .line 448
    :cond_3
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lru/stalker/anomaly/HubViews$HubMap;->lastX:F

    goto :goto_2

    .line 451
    :cond_4
    iget-boolean v0, p0, Lru/stalker/anomaly/HubViews$HubMap;->dragging:Z

    if-eqz v0, :cond_5

    move-object v0, v2

    goto :goto_0

    :cond_5
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v3

    invoke-direct {p0, v0, v3}, Lru/stalker/anomaly/HubViews$HubMap;->nearest(FF)Lru/stalker/anomaly/HubViews$HubMap$Spot;

    move-result-object v0

    :goto_0
    if-eqz v0, :cond_6

    .line 452
    iget-object v3, p0, Lru/stalker/anomaly/HubViews$HubMap;->pressed:Lru/stalker/anomaly/HubViews$HubMap$Spot;

    if-ne v0, v3, :cond_6

    iget-object v3, p0, Lru/stalker/anomaly/HubViews$HubMap;->listener:Lru/stalker/anomaly/HubViews$HubMap$Listener;

    if-eqz v3, :cond_6

    iget-object v4, v0, Lru/stalker/anomaly/HubViews$HubMap$Spot;->game:Ljava/lang/String;

    iget-object v0, v0, Lru/stalker/anomaly/HubViews$HubMap$Spot;->level:Ljava/lang/String;

    invoke-interface {v3, v4, v0}, Lru/stalker/anomaly/HubViews$HubMap$Listener;->onLevel(Ljava/lang/String;Ljava/lang/String;)V

    goto :goto_1

    :cond_6
    if-nez v0, :cond_7

    .line 453
    iget-boolean v0, p0, Lru/stalker/anomaly/HubViews$HubMap;->dragging:Z

    if-nez v0, :cond_7

    iget-object v0, p0, Lru/stalker/anomaly/HubViews$HubMap;->onEmptyTap:Ljava/lang/Runnable;

    if-eqz v0, :cond_7

    invoke-interface {v0}, Ljava/lang/Runnable;->run()V

    .line 454
    :cond_7
    :goto_1
    iput-object v2, p0, Lru/stalker/anomaly/HubViews$HubMap;->pressed:Lru/stalker/anomaly/HubViews$HubMap$Spot;

    goto :goto_2

    .line 437
    :cond_8
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v2

    invoke-direct {p0, v0, v2}, Lru/stalker/anomaly/HubViews$HubMap;->nearest(FF)Lru/stalker/anomaly/HubViews$HubMap$Spot;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/anomaly/HubViews$HubMap;->pressed:Lru/stalker/anomaly/HubViews$HubMap$Spot;

    .line 438
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    iput v0, p0, Lru/stalker/anomaly/HubViews$HubMap;->lastX:F

    iput v0, p0, Lru/stalker/anomaly/HubViews$HubMap;->downX:F

    const/4 v0, 0x0

    .line 439
    iput-boolean v0, p0, Lru/stalker/anomaly/HubViews$HubMap;->dragging:Z

    .line 440
    invoke-virtual {p0}, Lru/stalker/anomaly/HubViews$HubMap;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    invoke-interface {v0, v1}, Landroid/view/ViewParent;->requestDisallowInterceptTouchEvent(Z)V

    .line 460
    :goto_2
    invoke-super {p0, p1}, Landroid/view/View;->onTouchEvent(Landroid/view/MotionEvent;)Z

    return v1
.end method

.method screenOf(Ljava/lang/String;)[F
    .locals 3

    .line 361
    invoke-virtual {p0, p1}, Lru/stalker/anomaly/HubViews$HubMap;->spotByKey(Ljava/lang/String;)Lru/stalker/anomaly/HubViews$HubMap$Spot;

    move-result-object p1

    if-eqz p1, :cond_1

    .line 362
    iget v0, p0, Lru/stalker/anomaly/HubViews$HubMap;->scale:F

    const/4 v1, 0x0

    cmpg-float v0, v0, v1

    if-gtz v0, :cond_0

    goto :goto_0

    :cond_0
    const/4 v0, 0x2

    new-array v0, v0, [F

    iget v1, p1, Lru/stalker/anomaly/HubViews$HubMap$Spot;->x:F

    invoke-direct {p0, v1}, Lru/stalker/anomaly/HubViews$HubMap;->sx(F)F

    move-result v1

    const/4 v2, 0x0

    aput v1, v0, v2

    iget p1, p1, Lru/stalker/anomaly/HubViews$HubMap$Spot;->y:F

    invoke-direct {p0, p1}, Lru/stalker/anomaly/HubViews$HubMap;->sy(F)F

    move-result p1

    const/4 v1, 0x1

    aput p1, v0, v1

    return-object v0

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return-object p1
.end method

.method setClans(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "[",
            "Ljava/lang/Object;",
            ">;)V"
        }
    .end annotation

    .line 303
    iget-object v0, p0, Lru/stalker/anomaly/HubViews$HubMap;->clanRaw:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->clear()V

    if-eqz p1, :cond_0

    .line 304
    iget-object v0, p0, Lru/stalker/anomaly/HubViews$HubMap;->clanRaw:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 305
    :cond_0
    invoke-direct {p0}, Lru/stalker/anomaly/HubViews$HubMap;->rebuild()V

    return-void
.end method

.method setGame(Ljava/lang/String;)V
    .locals 0

    .line 297
    iput-object p1, p0, Lru/stalker/anomaly/HubViews$HubMap;->game:Ljava/lang/String;

    .line 298
    invoke-direct {p0}, Lru/stalker/anomaly/HubViews$HubMap;->rebuild()V

    return-void
.end method

.method setOwners(Lorg/json/JSONArray;)V
    .locals 10

    .line 378
    iget-object v0, p0, Lru/stalker/anomaly/HubViews$HubMap;->owners:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->clear()V

    .line 379
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    if-eqz p1, :cond_5

    const/4 v1, 0x0

    move v2, v1

    .line 380
    :goto_0
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v3

    if-ge v2, v3, :cond_5

    .line 381
    invoke-virtual {p1, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v3

    if-eqz v3, :cond_4

    .line 382
    const-string v4, "owner"

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->isNull(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_0

    goto :goto_2

    .line 383
    :cond_0
    const-string v5, "game"

    invoke-virtual {v3, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "level"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v5, v6}, Lru/stalker/anomaly/HubViews$HubMap;->placeKey(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    if-nez v5, :cond_1

    goto :goto_2

    .line 385
    :cond_1
    const-string v6, "top"

    invoke-virtual {v3, v6}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object v6

    if-eqz v6, :cond_2

    .line 386
    invoke-virtual {v6}, Lorg/json/JSONArray;->length()I

    move-result v7

    if-lez v7, :cond_2

    invoke-virtual {v6, v1}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v6

    const-string v7, "points"

    invoke-virtual {v6, v7}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v6

    goto :goto_1

    :cond_2
    const-wide/16 v6, 0x0

    .line 387
    :goto_1
    invoke-interface {v0, v5}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_3

    invoke-interface {v0, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/Long;

    invoke-virtual {v8}, Ljava/lang/Long;->longValue()J

    move-result-wide v8

    cmp-long v8, v8, v6

    if-ltz v8, :cond_3

    goto :goto_2

    .line 388
    :cond_3
    invoke-static {v6, v7}, Ljava/lang/Long;->valueOf(J)Ljava/lang/Long;

    move-result-object v6

    invoke-interface {v0, v5, v6}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 389
    iget-object v6, p0, Lru/stalker/anomaly/HubViews$HubMap;->owners:Ljava/util/Map;

    sget-object v7, Lru/stalker/anomaly/SocialArt;->FACTION_COLORS:[I

    invoke-virtual {v3, v4}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lru/stalker/anomaly/SocialArt;->factionIdx(Ljava/lang/String;)I

    move-result v3

    aget v3, v7, v3

    invoke-static {v3}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v6, v5, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_4
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_0

    .line 391
    :cond_5
    invoke-virtual {p0}, Lru/stalker/anomaly/HubViews$HubMap;->invalidate()V

    return-void
.end method

.method setPeople(Ljava/util/List;)V
    .locals 1
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lorg/json/JSONObject;",
            ">;)V"
        }
    .end annotation

    .line 288
    iget-object v0, p0, Lru/stalker/anomaly/HubViews$HubMap;->peopleAll:Ljava/util/List;

    if-eq p1, v0, :cond_0

    .line 289
    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 290
    iget-object v0, p0, Lru/stalker/anomaly/HubViews$HubMap;->peopleAll:Ljava/util/List;

    invoke-interface {v0, p1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 292
    :cond_0
    invoke-direct {p0}, Lru/stalker/anomaly/HubViews$HubMap;->rebuild()V

    return-void
.end method

.method spotByKey(Ljava/lang/String;)Lru/stalker/anomaly/HubViews$HubMap$Spot;
    .locals 1

    if-nez p1, :cond_0

    const/4 p1, 0x0

    return-object p1

    .line 357
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/HubViews$HubMap;->spots:Ljava/util/Map;

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Lru/stalker/anomaly/HubViews$HubMap$Spot;

    return-object p1
.end method
