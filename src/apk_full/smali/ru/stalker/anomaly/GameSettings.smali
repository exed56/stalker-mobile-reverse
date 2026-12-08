.class final Lru/stalker/anomaly/GameSettings;
.super Ljava/lang/Object;
.source "GameSettings.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/anomaly/GameSettings$Opt;,
        Lru/stalker/anomaly/GameSettings$Kind;
    }
.end annotation


# static fields
.field static final ALL:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lru/stalker/anomaly/GameSettings$Opt;",
            ">;"
        }
    .end annotation
.end field

.field private static final BY_KEY:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lru/stalker/anomaly/GameSettings$Opt;",
            ">;"
        }
    .end annotation
.end field

.field static final OFF_ON:[Ljava/lang/String;

.field static final OFF_ON_NAMES:[Ljava/lang/String;

.field static final PREF_PENDING:Ljava/lang/String; = "gset_pending"

.field static final PRESET_HIGH:I = 0x3

.field private static final PRESET_KEYS:[Ljava/lang/String;

.field static final PRESET_NAMES:[Ljava/lang/String;

.field static final PRESET_NOTES:[Ljava/lang/String;

.field static final PRESET_RES:[I

.field private static final PRESET_VALUES:[[Ljava/lang/String;

.field static final SEC_FX:I = 0x2

.field static final SEC_IMAGE:I = 0x3

.field static final SEC_LIGHT:I = 0x1

.field static final SEC_QUALITY:I

.field private static final TWINS:[[Ljava/lang/String;


# direct methods
.method static constructor <clinit>()V
    .locals 33

    .line 111
    const-string v0, "on"

    const-string v1, "off"

    filled-new-array {v1, v0}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/GameSettings;->OFF_ON:[Ljava/lang/String;

    .line 112
    const-string v2, "\u0412\u043a\u043b"

    const-string v3, "\u0412\u044b\u043a\u043b"

    filled-new-array {v3, v2}, [Ljava/lang/String;

    move-result-object v2

    sput-object v2, Lru/stalker/anomaly/GameSettings;->OFF_ON_NAMES:[Ljava/lang/String;

    .line 115
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    sput-object v4, Lru/stalker/anomaly/GameSettings;->ALL:Ljava/util/List;

    .line 116
    new-instance v4, Ljava/util/HashMap;

    invoke-direct {v4}, Ljava/util/HashMap;-><init>()V

    sput-object v4, Lru/stalker/anomaly/GameSettings;->BY_KEY:Ljava/util/Map;

    .line 122
    new-instance v5, Lru/stalker/anomaly/GameSettings$Opt;

    sget-object v8, Lru/stalker/anomaly/GameSettings$Kind;->SLIDER:Lru/stalker/anomaly/GameSettings$Kind;

    const-string v11, "\u0414\u0430\u043b\u044c\u043d\u043e\u0441\u0442\u044c \u0432\u0438\u0434\u0438\u043c\u043e\u0441\u0442\u0438"

    const-string v12, "\u041a\u0430\u043a \u0434\u0430\u043b\u0435\u043a\u043e \u043f\u0440\u043e\u0440\u0438\u0441\u043e\u0432\u0430\u043d \u043c\u0438\u0440. \u0414\u0430\u043b\u044c\u0448\u0435 \u2014 \u0431\u043e\u043b\u044c\u0448\u0435 \u043e\u0431\u044a\u0435\u043a\u0442\u043e\u0432 \u0432 \u043a\u0430\u0434\u0440\u0435"

    const-string v6, "rs_vis_distance"

    const/4 v7, 0x0

    const-string v9, "1."

    const/4 v10, 0x2

    invoke-direct/range {v5 .. v12}, Lru/stalker/anomaly/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/anomaly/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static {v5}, Lru/stalker/anomaly/GameSettings;->add(Lru/stalker/anomaly/GameSettings$Opt;)Lru/stalker/anomaly/GameSettings$Opt;

    move-result-object v4

    const v5, 0x3ecccccd    # 0.4f

    const/high16 v6, 0x3fc00000    # 1.5f

    .line 123
    invoke-virtual {v4, v5, v6}, Lru/stalker/anomaly/GameSettings$Opt;->range(FF)Lru/stalker/anomaly/GameSettings$Opt;

    .line 125
    new-instance v7, Lru/stalker/anomaly/GameSettings$Opt;

    sget-object v10, Lru/stalker/anomaly/GameSettings$Kind;->CHOICE:Lru/stalker/anomaly/GameSettings$Kind;

    const-string v13, "\u0420\u0430\u0434\u0438\u0443\u0441 \u0436\u0438\u0437\u043d\u0438 \u0432\u043e\u043a\u0440\u0443\u0433 \u0433\u0435\u0440\u043e\u044f"

    const-string v14, "\u0412 \u044d\u0442\u043e\u043c \u0440\u0430\u0434\u0438\u0443\u0441\u0435 \u041d\u041f\u0421 \u0438 \u043c\u043e\u043d\u0441\u0442\u0440\u044b \u0436\u0438\u0432\u0443\u0442 \u043f\u043e\u043b\u043d\u043e\u0439 \u0436\u0438\u0437\u043d\u044c\u044e, \u0434\u0430\u043b\u044c\u0448\u0435 \u2014 \u0443\u043f\u0440\u043e\u0449\u0451\u043d\u043d\u043e. \u041c\u0435\u043d\u044c\u0448\u0435 \u2014 \u0431\u043e\u043b\u044c\u0448\u0435 \u043a\u0430\u0434\u0440\u043e\u0432 \u0438 \u0440\u0435\u0436\u0435 \u0432\u044b\u043b\u0435\u0442\u044b \u043e\u0442 \u043d\u0435\u0445\u0432\u0430\u0442\u043a\u0438 \u043f\u0430\u043c\u044f\u0442\u0438"

    const-string v8, "al_mobile_radius"

    const/4 v9, 0x0

    const-string v11, "350"

    const/4 v12, 0x2

    invoke-direct/range {v7 .. v14}, Lru/stalker/anomaly/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/anomaly/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static {v7}, Lru/stalker/anomaly/GameSettings;->add(Lru/stalker/anomaly/GameSettings$Opt;)Lru/stalker/anomaly/GameSettings$Opt;

    move-result-object v4

    const-string v5, "500"

    const-string v7, "750"

    const-string v8, "250"

    const-string v9, "350"

    filled-new-array {v8, v9, v5, v7}, [Ljava/lang/String;

    move-result-object v5

    const-string v7, "500 \u043c"

    const-string v8, "750 \u043c (\u043a\u0430\u043a \u043d\u0430 \u041f\u041a)"

    const-string v9, "250 \u043c"

    const-string v10, "350 \u043c"

    filled-new-array {v9, v10, v7, v8}, [Ljava/lang/String;

    move-result-object v7

    .line 127
    invoke-virtual {v4, v5, v7}, Lru/stalker/anomaly/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/anomaly/GameSettings$Opt;

    .line 128
    new-instance v8, Lru/stalker/anomaly/GameSettings$Opt;

    sget-object v11, Lru/stalker/anomaly/GameSettings$Kind;->SLIDER:Lru/stalker/anomaly/GameSettings$Kind;

    const-string v14, "\u0414\u0435\u0442\u0430\u043b\u0438\u0437\u0430\u0446\u0438\u044f \u043e\u0431\u044a\u0435\u043a\u0442\u043e\u0432"

    const-string v15, "\u0421 \u043a\u0430\u043a\u043e\u0433\u043e \u0440\u0430\u0441\u0441\u0442\u043e\u044f\u043d\u0438\u044f \u043c\u043e\u0434\u0435\u043b\u0438 \u0441\u0442\u0430\u043d\u043e\u0432\u044f\u0442\u0441\u044f \u0443\u043f\u0440\u043e\u0449\u0451\u043d\u043d\u044b\u043c\u0438"

    const-string v9, "r__geometry_lod"

    const/4 v10, 0x0

    const-string v12, "0.75"

    const/4 v13, 0x2

    invoke-direct/range {v8 .. v15}, Lru/stalker/anomaly/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/anomaly/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static {v8}, Lru/stalker/anomaly/GameSettings;->add(Lru/stalker/anomaly/GameSettings$Opt;)Lru/stalker/anomaly/GameSettings$Opt;

    move-result-object v4

    const v5, 0x3dcccccd    # 0.1f

    .line 129
    invoke-virtual {v4, v5, v6}, Lru/stalker/anomaly/GameSettings$Opt;->range(FF)Lru/stalker/anomaly/GameSettings$Opt;

    .line 130
    new-instance v7, Lru/stalker/anomaly/GameSettings$Opt;

    sget-object v10, Lru/stalker/anomaly/GameSettings$Kind;->SLIDER:Lru/stalker/anomaly/GameSettings$Kind;

    const-string v13, "\u041f\u043b\u043e\u0442\u043d\u043e\u0441\u0442\u044c \u0442\u0440\u0430\u0432\u044b"

    const-string v14, "\u0413\u0443\u0449\u0435 \u0442\u0440\u0430\u0432\u0430 \u2014 \u0431\u043e\u043b\u044c\u0448\u0435 \u043d\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u0432 \u043f\u043e\u043b\u044f\u0445 \u0438 \u043d\u0430 \u0431\u043e\u043b\u043e\u0442\u0430\u0445"

    const-string v8, "r__detail_density"

    const/4 v9, 0x0

    const-string v11, "0.6"

    const/4 v12, 0x2

    invoke-direct/range {v7 .. v14}, Lru/stalker/anomaly/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/anomaly/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static {v7}, Lru/stalker/anomaly/GameSettings;->add(Lru/stalker/anomaly/GameSettings$Opt;)Lru/stalker/anomaly/GameSettings$Opt;

    move-result-object v4

    const v6, 0x3f7d70a4    # 0.99f

    .line 131
    invoke-virtual {v4, v5, v6}, Lru/stalker/anomaly/GameSettings$Opt;->range(FF)Lru/stalker/anomaly/GameSettings$Opt;

    move-result-object v4

    invoke-virtual {v4}, Lru/stalker/anomaly/GameSettings$Opt;->inverted()Lru/stalker/anomaly/GameSettings$Opt;

    .line 132
    new-instance v5, Lru/stalker/anomaly/GameSettings$Opt;

    sget-object v8, Lru/stalker/anomaly/GameSettings$Kind;->CHOICE:Lru/stalker/anomaly/GameSettings$Kind;

    const-string v11, "\u0414\u0430\u043b\u044c\u043d\u043e\u0441\u0442\u044c \u0442\u0440\u0430\u0432\u044b"

    const-string v12, "\u0414\u043e \u043a\u0430\u043a\u043e\u0433\u043e \u0440\u0430\u0441\u0441\u0442\u043e\u044f\u043d\u0438\u044f \u043f\u0440\u043e\u0440\u0438\u0441\u043e\u0432\u0430\u043d\u0430 \u0442\u0440\u0430\u0432\u0430"

    const-string v6, "r__detail_radius"

    const/4 v7, 0x0

    const-string v9, "49"

    const/4 v10, 0x2

    invoke-direct/range {v5 .. v12}, Lru/stalker/anomaly/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/anomaly/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static {v5}, Lru/stalker/anomaly/GameSettings;->add(Lru/stalker/anomaly/GameSettings$Opt;)Lru/stalker/anomaly/GameSettings$Opt;

    move-result-object v4

    const-string v5, "100"

    const-string v6, "150"

    const-string v7, "49"

    const-string v8, "75"

    filled-new-array {v7, v8, v5, v6}, [Ljava/lang/String;

    move-result-object v5

    const-string v6, "\u0414\u0430\u043b\u0435\u043a\u043e"

    const-string v7, "\u041e\u0447\u0435\u043d\u044c \u0434\u0430\u043b\u0435\u043a\u043e"

    const-string v8, "\u0411\u043b\u0438\u0437\u043a\u043e"

    const-string v9, "\u0421\u0440\u0435\u0434\u043d\u0435"

    filled-new-array {v8, v9, v6, v7}, [Ljava/lang/String;

    move-result-object v6

    .line 134
    invoke-virtual {v4, v5, v6}, Lru/stalker/anomaly/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/anomaly/GameSettings$Opt;

    .line 135
    new-instance v7, Lru/stalker/anomaly/GameSettings$Opt;

    sget-object v10, Lru/stalker/anomaly/GameSettings$Kind;->CHOICE:Lru/stalker/anomaly/GameSettings$Kind;

    const-string v13, "\u041a\u0430\u0447\u0435\u0441\u0442\u0432\u043e \u0442\u0435\u043a\u0441\u0442\u0443\u0440"

    const-string v14, "\u0427\u0451\u0442\u043a\u043e\u0441\u0442\u044c \u043f\u043e\u0432\u0435\u0440\u0445\u043d\u043e\u0441\u0442\u0435\u0439. \u0412\u044b\u0448\u0435 \u2014 \u0431\u043e\u043b\u044c\u0448\u0435 \u043f\u0430\u043c\u044f\u0442\u0438 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430"

    const-string v8, "texture_lod"

    const/4 v9, 0x0

    const-string v11, "1"

    const/4 v12, 0x1

    invoke-direct/range {v7 .. v14}, Lru/stalker/anomaly/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/anomaly/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static {v7}, Lru/stalker/anomaly/GameSettings;->add(Lru/stalker/anomaly/GameSettings$Opt;)Lru/stalker/anomaly/GameSettings$Opt;

    move-result-object v4

    const-string v5, "4"

    const-string v6, "3"

    const-string v7, "2"

    const-string v8, "1"

    const-string v9, "0"

    filled-new-array {v5, v6, v7, v8, v9}, [Ljava/lang/String;

    move-result-object v10

    const-string v11, "\u041c\u0430\u043a\u0441\u0438\u043c."

    const-string v12, "\u041c\u0438\u043d\u0438\u043c."

    const-string v13, "\u041d\u0438\u0437\u043a\u043e\u0435"

    const-string v14, "\u0421\u0440\u0435\u0434\u043d\u0435\u0435"

    const-string v15, "\u0412\u044b\u0441\u043e\u043a\u043e\u0435"

    filled-new-array {v12, v13, v14, v15, v11}, [Ljava/lang/String;

    move-result-object v11

    .line 137
    invoke-virtual {v4, v10, v11}, Lru/stalker/anomaly/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/anomaly/GameSettings$Opt;

    .line 138
    new-instance v16, Lru/stalker/anomaly/GameSettings$Opt;

    sget-object v19, Lru/stalker/anomaly/GameSettings$Kind;->CHOICE:Lru/stalker/anomaly/GameSettings$Kind;

    const-string v22, "\u0414\u0435\u0442\u0430\u043b\u0438 \u043f\u043e\u0441\u0442\u0440\u043e\u0435\u043a \u0432\u0434\u0430\u043b\u0438"

    const-string v23, "\u041c\u0435\u043b\u043a\u0438\u0435 \u0434\u0435\u0442\u0430\u043b\u0438 \u0434\u043e\u043c\u043e\u0432 \u0438 \u0443\u0440\u043e\u0432\u043d\u044f \u0432\u0434\u0430\u043b\u0438 \u043d\u0435 \u0440\u0438\u0441\u0443\u044e\u0442\u0441\u044f. \u041d\u0438\u0436\u0435 \u2014 \u0431\u043e\u043b\u044c\u0448\u0435 \u043a\u0430\u0434\u0440\u043e\u0432"

    const-string v17, "r__optimize_static_geom"

    const/16 v18, 0x0

    const-string v20, "1"

    const/16 v21, 0x2

    invoke-direct/range {v16 .. v23}, Lru/stalker/anomaly/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/anomaly/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static/range {v16 .. v16}, Lru/stalker/anomaly/GameSettings;->add(Lru/stalker/anomaly/GameSettings$Opt;)Lru/stalker/anomaly/GameSettings$Opt;

    move-result-object v4

    filled-new-array {v5, v6, v7, v8, v9}, [Ljava/lang/String;

    move-result-object v10

    const-string v11, "\u0412\u044b\u0441\u043e\u043a\u0430\u044f"

    const-string v12, "\u041f\u043e\u043b\u043d\u0430\u044f"

    move-object/from16 v16, v1

    const-string v1, "\u041c\u0438\u043d\u0438\u043c\u0443\u043c"

    move-object/from16 v17, v13

    const-string v13, "\u041d\u0438\u0437\u043a\u0430\u044f"

    move-object/from16 v18, v14

    const-string v14, "\u0421\u0440\u0435\u0434\u043d\u044f\u044f"

    filled-new-array {v1, v13, v14, v11, v12}, [Ljava/lang/String;

    move-result-object v11

    .line 139
    invoke-virtual {v4, v10, v11}, Lru/stalker/anomaly/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/anomaly/GameSettings$Opt;

    .line 141
    new-instance v19, Lru/stalker/anomaly/GameSettings$Opt;

    sget-object v22, Lru/stalker/anomaly/GameSettings$Kind;->CHOICE:Lru/stalker/anomaly/GameSettings$Kind;

    const-string v25, "\u0414\u0435\u0442\u0430\u043b\u0438 \u043f\u0440\u0435\u0434\u043c\u0435\u0442\u043e\u0432 \u0432\u0434\u0430\u043b\u0438"

    const-string v26, "\u041c\u0435\u043b\u043a\u0438\u0435 \u043f\u0440\u0435\u0434\u043c\u0435\u0442\u044b \u0438 \u043c\u0443\u0441\u043e\u0440 \u0432\u0434\u0430\u043b\u0438 \u043d\u0435 \u0440\u0438\u0441\u0443\u044e\u0442\u0441\u044f. \u041d\u0438\u0436\u0435 \u2014 \u0431\u043e\u043b\u044c\u0448\u0435 \u043a\u0430\u0434\u0440\u043e\u0432"

    const-string v20, "r__optimize_dynamic_geom"

    const/16 v21, 0x0

    const-string v23, "1"

    const/16 v24, 0x2

    invoke-direct/range {v19 .. v26}, Lru/stalker/anomaly/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/anomaly/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static/range {v19 .. v19}, Lru/stalker/anomaly/GameSettings;->add(Lru/stalker/anomaly/GameSettings$Opt;)Lru/stalker/anomaly/GameSettings$Opt;

    move-result-object v4

    filled-new-array {v5, v6, v7, v8, v9}, [Ljava/lang/String;

    move-result-object v6

    const-string v10, "\u0412\u044b\u0441\u043e\u043a\u0430\u044f"

    const-string v11, "\u041f\u043e\u043b\u043d\u0430\u044f"

    const-string v12, "\u041d\u0438\u0437\u043a\u0430\u044f"

    const-string v13, "\u0421\u0440\u0435\u0434\u043d\u044f\u044f"

    filled-new-array {v1, v12, v13, v10, v11}, [Ljava/lang/String;

    move-result-object v10

    .line 142
    invoke-virtual {v4, v6, v10}, Lru/stalker/anomaly/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/anomaly/GameSettings$Opt;

    .line 144
    new-instance v19, Lru/stalker/anomaly/GameSettings$Opt;

    sget-object v22, Lru/stalker/anomaly/GameSettings$Kind;->TOGGLE:Lru/stalker/anomaly/GameSettings$Kind;

    const-string v25, "\u0423\u043f\u0440\u043e\u0449\u0451\u043d\u043d\u044b\u0435 \u0442\u0435\u043d\u0438 \u043c\u0435\u043b\u043e\u0447\u0438"

    const-string v26, "\u041c\u0435\u043b\u043a\u0438\u0435 \u043f\u0440\u0435\u0434\u043c\u0435\u0442\u044b \u043d\u0435 \u043e\u0442\u0431\u0440\u0430\u0441\u044b\u0432\u0430\u044e\u0442 \u0442\u0435\u043d\u0438 \u043e\u0442 \u0441\u043e\u043b\u043d\u0446\u0430 \u2014 \u0437\u0430\u043c\u0435\u0442\u043d\u043e \u0431\u044b\u0441\u0442\u0440\u0435\u0435, \u043f\u043e\u0447\u0442\u0438 \u043d\u0435 \u0432\u0438\u0434\u043d\u043e"

    const-string v20, "r__optimize_shadow_geom"

    const-string v23, "on"

    invoke-direct/range {v19 .. v26}, Lru/stalker/anomaly/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/anomaly/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static/range {v19 .. v19}, Lru/stalker/anomaly/GameSettings;->add(Lru/stalker/anomaly/GameSettings$Opt;)Lru/stalker/anomaly/GameSettings$Opt;

    move-result-object v4

    .line 145
    invoke-virtual {v4, v0, v2}, Lru/stalker/anomaly/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/anomaly/GameSettings$Opt;

    move-result-object v4

    invoke-virtual {v4}, Lru/stalker/anomaly/GameSettings$Opt;->cheapOn()Lru/stalker/anomaly/GameSettings$Opt;

    .line 146
    new-instance v19, Lru/stalker/anomaly/GameSettings$Opt;

    sget-object v22, Lru/stalker/anomaly/GameSettings$Kind;->SLIDER:Lru/stalker/anomaly/GameSettings$Kind;

    const-string v25, "\u0412\u044b\u0441\u043e\u0442\u0430 \u0442\u0440\u0430\u0432\u044b"

    const-string v26, "\u0412\u044b\u0448\u0435 \u0442\u0440\u0430\u0432\u0430 \u2014 \u0431\u043e\u0433\u0430\u0447\u0435 \u043f\u043e\u043b\u0435, \u043d\u043e \u0431\u043e\u043b\u044c\u0448\u0435 \u0437\u0430\u043a\u0440\u044b\u0432\u0430\u0435\u0442 \u043e\u0431\u0437\u043e\u0440"

    const-string v20, "r__detail_height"

    const-string v23, "1."

    const/16 v24, 0x1

    invoke-direct/range {v19 .. v26}, Lru/stalker/anomaly/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/anomaly/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static/range {v19 .. v19}, Lru/stalker/anomaly/GameSettings;->add(Lru/stalker/anomaly/GameSettings$Opt;)Lru/stalker/anomaly/GameSettings$Opt;

    move-result-object v4

    const/high16 v6, 0x3f000000    # 0.5f

    const/high16 v10, 0x40000000    # 2.0f

    .line 147
    invoke-virtual {v4, v6, v10}, Lru/stalker/anomaly/GameSettings$Opt;->range(FF)Lru/stalker/anomaly/GameSettings$Opt;

    move-result-object v4

    const-string v11, "\u00d7"

    invoke-virtual {v4, v11}, Lru/stalker/anomaly/GameSettings$Opt;->unit(Ljava/lang/String;)Lru/stalker/anomaly/GameSettings$Opt;

    .line 148
    new-instance v19, Lru/stalker/anomaly/GameSettings$Opt;

    sget-object v22, Lru/stalker/anomaly/GameSettings$Kind;->CHOICE:Lru/stalker/anomaly/GameSettings$Kind;

    const-string v25, "\u0424\u0438\u043b\u044c\u0442\u0440\u0430\u0446\u0438\u044f \u0442\u0435\u043a\u0441\u0442\u0443\u0440"

    const-string v26, "\u0427\u0451\u0442\u043a\u043e\u0441\u0442\u044c \u0434\u043e\u0440\u043e\u0433\u0438 \u0438 \u0437\u0435\u043c\u043b\u0438 \u043f\u043e\u0434 \u0443\u0433\u043b\u043e\u043c, \u0432\u0434\u0430\u043b\u0438"

    const-string v20, "r__tf_aniso"

    const-string v23, "8"

    invoke-direct/range {v19 .. v26}, Lru/stalker/anomaly/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/anomaly/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static/range {v19 .. v19}, Lru/stalker/anomaly/GameSettings;->add(Lru/stalker/anomaly/GameSettings$Opt;)Lru/stalker/anomaly/GameSettings$Opt;

    move-result-object v4

    const-string v12, "8"

    const-string v13, "16"

    filled-new-array {v8, v7, v5, v12, v13}, [Ljava/lang/String;

    move-result-object v5

    const-string v7, "8\u00d7"

    const-string v12, "16\u00d7"

    const-string v13, "2\u00d7"

    const-string v14, "4\u00d7"

    filled-new-array {v3, v13, v14, v7, v12}, [Ljava/lang/String;

    move-result-object v7

    .line 150
    invoke-virtual {v4, v5, v7}, Lru/stalker/anomaly/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/anomaly/GameSettings$Opt;

    .line 153
    new-instance v19, Lru/stalker/anomaly/GameSettings$Opt;

    sget-object v22, Lru/stalker/anomaly/GameSettings$Kind;->CHOICE:Lru/stalker/anomaly/GameSettings$Kind;

    const-string v25, "\u041e\u0441\u0432\u0435\u0449\u0435\u043d\u0438\u0435"

    const-string v26, "\u0421\u0442\u0430\u0442\u0438\u0447\u0435\u0441\u043a\u043e\u0435 \u2014 \u0441\u0432\u0435\u0442 \u0438\u0437 \u043a\u0430\u0440\u0442 \u0443\u0440\u043e\u0432\u043d\u044f, \u043a\u0430\u043a \u043d\u0430 \u0441\u043b\u0430\u0431\u044b\u0445 \u043a\u043e\u043c\u043f\u044c\u044e\u0442\u0435\u0440\u0430\u0445: \u0437\u0430\u043c\u0435\u0442\u043d\u043e \u0431\u044b\u0441\u0442\u0440\u0435\u0435. \u0421\u043e\u043b\u043d\u0446\u0435, \u0442\u0435\u043d\u0438 \u0438 \u043e\u0441\u0442\u0430\u043b\u044c\u043d\u043e\u0439 \u0441\u0432\u0435\u0442 \u043d\u0438\u0436\u0435 \u2014 \u0442\u043e\u043b\u044c\u043a\u043e \u0432 \u0434\u0438\u043d\u0430\u043c\u0438\u0447\u0435\u0441\u043a\u043e\u043c"

    const-string v20, "renderer"

    const/16 v21, 0x1

    const-string v23, "renderer_r1"

    const/16 v24, 0x3

    invoke-direct/range {v19 .. v26}, Lru/stalker/anomaly/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/anomaly/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static/range {v19 .. v19}, Lru/stalker/anomaly/GameSettings;->add(Lru/stalker/anomaly/GameSettings$Opt;)Lru/stalker/anomaly/GameSettings$Opt;

    move-result-object v4

    const-string v5, "renderer_r3"

    const-string v7, "renderer_r4"

    const-string v12, "renderer_r1"

    const-string v13, "renderer_r2"

    filled-new-array {v12, v13, v5, v7}, [Ljava/lang/String;

    move-result-object v5

    const-string v7, "\u0414\u0438\u043d\u0430\u043c\u0438\u0447\u0435\u0441\u043a\u043e\u0435 (DX10)"

    const-string v12, "\u041c\u0430\u043a\u0441\u0438\u043c\u0430\u043b\u044c\u043d\u043e\u0435 (DX11)"

    const-string v13, "\u0421\u0442\u0430\u0442\u0438\u0447\u0435\u0441\u043a\u043e\u0435 (DX8)"

    const-string v14, "\u041f\u043e\u043b\u043d\u043e\u0435 (DX9)"

    filled-new-array {v13, v14, v7, v12}, [Ljava/lang/String;

    move-result-object v7

    .line 158
    invoke-virtual {v4, v5, v7}, Lru/stalker/anomaly/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/anomaly/GameSettings$Opt;

    .line 160
    new-instance v19, Lru/stalker/anomaly/GameSettings$Opt;

    sget-object v22, Lru/stalker/anomaly/GameSettings$Kind;->TOGGLE:Lru/stalker/anomaly/GameSettings$Kind;

    const-string v25, "\u041e\u0441\u0432\u0435\u0449\u0435\u043d\u0438\u0435 \u0441\u043e\u043b\u043d\u0446\u0435\u043c"

    const-string v26, "\u041f\u0440\u044f\u043c\u043e\u0439 \u0441\u0432\u0435\u0442 \u0441\u043e\u043b\u043d\u0446\u0430. \u0411\u0435\u0437 \u043d\u0435\u0433\u043e \u0434\u043d\u0451\u043c \u0442\u0435\u043c\u043d\u043e \u0438 \u043f\u043b\u043e\u0441\u043a\u043e"

    const-string v20, "r2_sun"

    const-string v23, "on"

    const/16 v24, 0x2

    invoke-direct/range {v19 .. v26}, Lru/stalker/anomaly/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/anomaly/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static/range {v19 .. v19}, Lru/stalker/anomaly/GameSettings;->add(Lru/stalker/anomaly/GameSettings$Opt;)Lru/stalker/anomaly/GameSettings$Opt;

    move-result-object v4

    .line 161
    invoke-virtual {v4, v0, v2}, Lru/stalker/anomaly/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/anomaly/GameSettings$Opt;

    .line 162
    new-instance v19, Lru/stalker/anomaly/GameSettings$Opt;

    sget-object v22, Lru/stalker/anomaly/GameSettings$Kind;->TOGGLE:Lru/stalker/anomaly/GameSettings$Kind;

    const-string v25, "\u0422\u0435\u043d\u0438 \u043e\u0442 \u0441\u043e\u043b\u043d\u0446\u0430"

    const-string v26, "\u0421\u0430\u043c\u0430\u044f \u0442\u044f\u0436\u0451\u043b\u0430\u044f \u0447\u0430\u0441\u0442\u044c \u0441\u043e\u043b\u043d\u0446\u0430. \u0411\u0435\u0437 \u0442\u0435\u043d\u0435\u0439 \u0441\u0432\u0435\u0442 \u043e\u0441\u0442\u0430\u0451\u0442\u0441\u044f, \u0430 \u0438\u0433\u0440\u0430 \u0437\u0430\u043c\u0435\u0442\u043d\u043e \u0431\u044b\u0441\u0442\u0440\u0435\u0435"

    const-string v20, "r2_sun_shadows"

    const-string v23, "on"

    const/16 v24, 0x3

    invoke-direct/range {v19 .. v26}, Lru/stalker/anomaly/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/anomaly/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static/range {v19 .. v19}, Lru/stalker/anomaly/GameSettings;->add(Lru/stalker/anomaly/GameSettings$Opt;)Lru/stalker/anomaly/GameSettings$Opt;

    move-result-object v4

    .line 163
    invoke-virtual {v4, v0, v2}, Lru/stalker/anomaly/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/anomaly/GameSettings$Opt;

    .line 164
    new-instance v19, Lru/stalker/anomaly/GameSettings$Opt;

    sget-object v22, Lru/stalker/anomaly/GameSettings$Kind;->TOGGLE:Lru/stalker/anomaly/GameSettings$Kind;

    const-string v25, "\u0410\u0432\u0442\u043e\u043e\u0442\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u0435 \u0442\u0435\u043d\u0435\u0439"

    const-string v26, "\u0415\u0441\u043b\u0438 \u043a\u0430\u0434\u0440\u043e\u0432 \u0434\u043e\u043b\u0433\u043e \u043d\u0435 \u0445\u0432\u0430\u0442\u0430\u0435\u0442, \u0442\u0435\u043d\u0438 \u043e\u0442 \u0441\u043e\u043b\u043d\u0446\u0430 \u0432\u044b\u043a\u043b\u044e\u0447\u0430\u044e\u0442\u0441\u044f \u0434\u043e \u0441\u043b\u0435\u0434\u0443\u044e\u0449\u0435\u0433\u043e \u0443\u0440\u043e\u0432\u043d\u044f. \u0411\u0435\u0437 \u043d\u0438\u0445 \u0441\u043e\u043b\u043d\u0446\u0435 \u0441\u0432\u0435\u0442\u0438\u0442 \u0438 \u0432 \u0434\u043e\u043c\u0430\u0445"

    const-string v20, "rs_sun_shadows_auto"

    const-string v23, "0"

    const/16 v24, 0x0

    invoke-direct/range {v19 .. v26}, Lru/stalker/anomaly/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/anomaly/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static/range {v19 .. v19}, Lru/stalker/anomaly/GameSettings;->add(Lru/stalker/anomaly/GameSettings$Opt;)Lru/stalker/anomaly/GameSettings$Opt;

    move-result-object v4

    filled-new-array {v9, v8}, [Ljava/lang/String;

    move-result-object v5

    .line 166
    invoke-virtual {v4, v5, v2}, Lru/stalker/anomaly/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/anomaly/GameSettings$Opt;

    .line 167
    new-instance v19, Lru/stalker/anomaly/GameSettings$Opt;

    sget-object v22, Lru/stalker/anomaly/GameSettings$Kind;->CHOICE:Lru/stalker/anomaly/GameSettings$Kind;

    const-string v25, "\u041a\u0430\u0447\u0435\u0441\u0442\u0432\u043e \u0441\u043e\u043b\u043d\u0435\u0447\u043d\u044b\u0445 \u0442\u0435\u043d\u0435\u0439"

    const-string v26, "\u0427\u0451\u0442\u043a\u043e\u0441\u0442\u044c \u0438 \u0434\u0430\u043b\u044c\u043d\u043e\u0441\u0442\u044c \u0442\u0435\u043d\u0435\u0439 \u043e\u0442 \u0441\u043e\u043b\u043d\u0446\u0430"

    const-string v20, "r2_sun_quality"

    const-string v23, "st_opt_medium"

    const/16 v24, 0x3

    invoke-direct/range {v19 .. v26}, Lru/stalker/anomaly/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/anomaly/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static/range {v19 .. v19}, Lru/stalker/anomaly/GameSettings;->add(Lru/stalker/anomaly/GameSettings$Opt;)Lru/stalker/anomaly/GameSettings$Opt;

    move-result-object v4

    const-string v5, "st_opt_low"

    const-string v7, "st_opt_medium"

    const-string v12, "st_opt_high"

    filled-new-array {v5, v7, v12}, [Ljava/lang/String;

    move-result-object v13

    move-object/from16 v14, v17

    move-object/from16 v10, v18

    filled-new-array {v14, v10, v15}, [Ljava/lang/String;

    move-result-object v6

    .line 169
    invoke-virtual {v4, v13, v6}, Lru/stalker/anomaly/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/anomaly/GameSettings$Opt;

    .line 170
    new-instance v19, Lru/stalker/anomaly/GameSettings$Opt;

    sget-object v22, Lru/stalker/anomaly/GameSettings$Kind;->CHOICE:Lru/stalker/anomaly/GameSettings$Kind;

    const-string v25, "\u0420\u0430\u0437\u043c\u0435\u0440 \u043a\u0430\u0440\u0442\u044b \u0442\u0435\u043d\u0435\u0439"

    const-string v26, "\u0411\u043e\u043b\u044c\u0448\u0435 \u2014 \u0440\u0435\u0437\u0447\u0435 \u043a\u0440\u0430\u044f \u0442\u0435\u043d\u0435\u0439, \u043d\u043e \u0431\u043e\u043b\u044c\u0448\u0435 \u043f\u0430\u043c\u044f\u0442\u0438 \u0438 \u043d\u0430\u0433\u0440\u0443\u0437\u043a\u0438"

    const-string v20, "r2_smap_size"

    const-string v23, "2048"

    const/16 v24, 0x2

    invoke-direct/range {v19 .. v26}, Lru/stalker/anomaly/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/anomaly/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static/range {v19 .. v19}, Lru/stalker/anomaly/GameSettings;->add(Lru/stalker/anomaly/GameSettings$Opt;)Lru/stalker/anomaly/GameSettings$Opt;

    move-result-object v4

    const-string v6, "3072"

    const-string v13, "4096"

    move-object/from16 v19, v1

    const-string v1, "1024"

    move-object/from16 v20, v11

    const-string v11, "1536"

    move-object/from16 v21, v8

    const-string v8, "2048"

    filled-new-array {v1, v11, v8, v6, v13}, [Ljava/lang/String;

    move-result-object v1

    const-string v6, "3072"

    const-string v8, "4096"

    const-string v11, "1024"

    const-string v13, "1536"

    move-object/from16 v22, v9

    const-string v9, "2048"

    filled-new-array {v11, v13, v9, v6, v8}, [Ljava/lang/String;

    move-result-object v6

    .line 172
    invoke-virtual {v4, v1, v6}, Lru/stalker/anomaly/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/anomaly/GameSettings$Opt;

    .line 173
    new-instance v23, Lru/stalker/anomaly/GameSettings$Opt;

    sget-object v26, Lru/stalker/anomaly/GameSettings$Kind;->TOGGLE:Lru/stalker/anomaly/GameSettings$Kind;

    const-string v29, "\u0422\u0435\u043d\u0438 \u043e\u0442 \u0442\u0440\u0430\u0432\u044b"

    const-string v30, "\u0422\u0440\u0430\u0432\u0430 \u0438 \u043a\u0443\u0441\u0442\u044b \u043e\u0442\u0431\u0440\u0430\u0441\u044b\u0432\u0430\u044e\u0442 \u0442\u0435\u043d\u044c \u043e\u0442 \u0441\u043e\u043b\u043d\u0446\u0430"

    const-string v24, "r2_sun_details"

    const/16 v25, 0x1

    const-string v27, "off"

    const/16 v28, 0x2

    invoke-direct/range {v23 .. v30}, Lru/stalker/anomaly/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/anomaly/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static/range {v23 .. v23}, Lru/stalker/anomaly/GameSettings;->add(Lru/stalker/anomaly/GameSettings$Opt;)Lru/stalker/anomaly/GameSettings$Opt;

    move-result-object v1

    .line 174
    invoke-virtual {v1, v0, v2}, Lru/stalker/anomaly/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/anomaly/GameSettings$Opt;

    .line 175
    new-instance v23, Lru/stalker/anomaly/GameSettings$Opt;

    sget-object v26, Lru/stalker/anomaly/GameSettings$Kind;->CHOICE:Lru/stalker/anomaly/GameSettings$Kind;

    const-string v29, "\u0417\u0430\u0442\u0435\u043d\u0435\u043d\u0438\u0435 \u0432 \u0443\u0433\u043b\u0430\u0445"

    const-string v30, "\u041c\u044f\u0433\u043a\u0430\u044f \u0442\u0435\u043d\u044c \u0432 \u0443\u0433\u043b\u0430\u0445 \u0438 \u0449\u0435\u043b\u044f\u0445 \u2014 \u043e\u0431\u044a\u0451\u043c \u043a\u0430\u0440\u0442\u0438\u043d\u043a\u0438"

    const-string v24, "r2_ssao"

    const-string v27, "st_opt_high"

    const/16 v28, 0x3

    invoke-direct/range {v23 .. v30}, Lru/stalker/anomaly/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/anomaly/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static/range {v23 .. v23}, Lru/stalker/anomaly/GameSettings;->add(Lru/stalker/anomaly/GameSettings$Opt;)Lru/stalker/anomaly/GameSettings$Opt;

    move-result-object v1

    const-string v4, "st_opt_off"

    filled-new-array {v4, v5, v7, v12}, [Ljava/lang/String;

    move-result-object v6

    filled-new-array {v3, v14, v10, v15}, [Ljava/lang/String;

    move-result-object v8

    .line 177
    invoke-virtual {v1, v6, v8}, Lru/stalker/anomaly/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/anomaly/GameSettings$Opt;

    .line 179
    new-instance v23, Lru/stalker/anomaly/GameSettings$Opt;

    sget-object v26, Lru/stalker/anomaly/GameSettings$Kind;->CHOICE:Lru/stalker/anomaly/GameSettings$Kind;

    const-string v29, "\u0421\u043e\u043b\u043d\u0435\u0447\u043d\u044b\u0435 \u043b\u0443\u0447\u0438"

    const-string v30, "\u041b\u0443\u0447\u0438 \u0441\u0432\u0435\u0442\u0430 \u0441\u043a\u0432\u043e\u0437\u044c \u043b\u0438\u0441\u0442\u0432\u0443 \u0438 \u043e\u043a\u043d\u0430"

    const-string v24, "r2_sun_shafts"

    const-string v27, "st_opt_medium"

    invoke-direct/range {v23 .. v30}, Lru/stalker/anomaly/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/anomaly/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static/range {v23 .. v23}, Lru/stalker/anomaly/GameSettings;->add(Lru/stalker/anomaly/GameSettings$Opt;)Lru/stalker/anomaly/GameSettings$Opt;

    move-result-object v1

    filled-new-array {v4, v5, v7, v12}, [Ljava/lang/String;

    move-result-object v6

    const-string v8, "\u0421\u0440\u0435\u0434\u043d\u0438\u0435"

    const-string v9, "\u0412\u044b\u0441\u043e\u043a\u0438\u0435"

    const-string v10, "\u041d\u0438\u0437\u043a\u0438\u0435"

    filled-new-array {v3, v10, v8, v9}, [Ljava/lang/String;

    move-result-object v8

    .line 181
    invoke-virtual {v1, v6, v8}, Lru/stalker/anomaly/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/anomaly/GameSettings$Opt;

    .line 183
    new-instance v23, Lru/stalker/anomaly/GameSettings$Opt;

    sget-object v26, Lru/stalker/anomaly/GameSettings$Kind;->CHOICE:Lru/stalker/anomaly/GameSettings$Kind;

    const-string v29, "\u0412\u0438\u0434 \u0441\u043e\u043b\u043d\u0435\u0447\u043d\u044b\u0445 \u043b\u0443\u0447\u0435\u0439"

    const-string v30, "\u041a\u0430\u043a \u0432 \u00ab\u0410\u043d\u043e\u043c\u0430\u043b\u0438\u0438\u00bb: \u044d\u043a\u0440\u0430\u043d\u043d\u044b\u0435 \u2014 \u043b\u0451\u0433\u043a\u0438\u0435 \u043b\u0443\u0447\u0438 \u0441\u043a\u0432\u043e\u0437\u044c \u043b\u0438\u0441\u0442\u0432\u0443, \u043e\u0431\u044a\u0451\u043c\u043d\u044b\u0435 \u2014 \u0442\u044f\u0436\u0435\u043b\u0435\u0435, \u043e\u0431\u0430 \u0432\u043c\u0435\u0441\u0442\u0435 \u2014 \u043a\u0440\u0430\u0441\u0438\u0432\u0435\u0435 \u0432\u0441\u0435\u0433\u043e"

    const-string v24, "r2_sunshafts_mode"

    const-string v27, "screen_space"

    const/16 v28, 0x2

    invoke-direct/range {v23 .. v30}, Lru/stalker/anomaly/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/anomaly/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static/range {v23 .. v23}, Lru/stalker/anomaly/GameSettings;->add(Lru/stalker/anomaly/GameSettings$Opt;)Lru/stalker/anomaly/GameSettings$Opt;

    move-result-object v1

    const-string v6, "volumetric"

    const-string v8, "combined"

    const-string v9, "screen_space"

    move-object/from16 v10, v16

    filled-new-array {v10, v9, v6, v8}, [Ljava/lang/String;

    move-result-object v6

    const-string v8, "\u041e\u0431\u044a\u0451\u043c\u043d\u044b\u0435"

    const-string v9, "\u041e\u0431\u0430"

    const-string v10, "\u042d\u043a\u0440\u0430\u043d\u043d\u044b\u0435"

    filled-new-array {v3, v10, v8, v9}, [Ljava/lang/String;

    move-result-object v8

    .line 185
    invoke-virtual {v1, v6, v8}, Lru/stalker/anomaly/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/anomaly/GameSettings$Opt;

    .line 186
    new-instance v23, Lru/stalker/anomaly/GameSettings$Opt;

    sget-object v26, Lru/stalker/anomaly/GameSettings$Kind;->TOGGLE:Lru/stalker/anomaly/GameSettings$Kind;

    const-string v29, "\u0411\u043b\u0438\u043a\u0438 \u043e\u0431\u044a\u0435\u043a\u0442\u0438\u0432\u0430"

    const-string v30, "\u0411\u043b\u0438\u043a\u0438 \u043e\u0442 \u0441\u043e\u043b\u043d\u0446\u0430 \u0438 \u044f\u0440\u043a\u0438\u0445 \u043b\u0430\u043c\u043f, \u043a\u0430\u043a \u0432 \u043a\u0430\u043c\u0435\u0440\u0435"

    const-string v24, "r__lens_flares"

    const-string v27, "on"

    const/16 v28, 0x1

    invoke-direct/range {v23 .. v30}, Lru/stalker/anomaly/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/anomaly/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static/range {v23 .. v23}, Lru/stalker/anomaly/GameSettings;->add(Lru/stalker/anomaly/GameSettings$Opt;)Lru/stalker/anomaly/GameSettings$Opt;

    move-result-object v1

    .line 187
    invoke-virtual {v1, v0, v2}, Lru/stalker/anomaly/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/anomaly/GameSettings$Opt;

    .line 188
    new-instance v23, Lru/stalker/anomaly/GameSettings$Opt;

    sget-object v26, Lru/stalker/anomaly/GameSettings$Kind;->TOGGLE:Lru/stalker/anomaly/GameSettings$Kind;

    const-string v29, "\u041e\u0431\u044a\u0451\u043c\u043d\u044b\u0439 \u0441\u0432\u0435\u0442"

    const-string v30, "\u0412\u0438\u0434\u0438\u043c\u044b\u0435 \u043a\u043e\u043d\u0443\u0441\u044b \u0441\u0432\u0435\u0442\u0430 \u043e\u0442 \u0444\u043e\u043d\u0430\u0440\u0435\u0439 \u0438 \u043b\u0430\u043c\u043f"

    const-string v24, "r2_volumetric_lights"

    const-string v27, "on"

    const/16 v28, 0x3

    invoke-direct/range {v23 .. v30}, Lru/stalker/anomaly/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/anomaly/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static/range {v23 .. v23}, Lru/stalker/anomaly/GameSettings;->add(Lru/stalker/anomaly/GameSettings$Opt;)Lru/stalker/anomaly/GameSettings$Opt;

    move-result-object v1

    .line 189
    invoke-virtual {v1, v0, v2}, Lru/stalker/anomaly/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/anomaly/GameSettings$Opt;

    .line 190
    new-instance v23, Lru/stalker/anomaly/GameSettings$Opt;

    sget-object v26, Lru/stalker/anomaly/GameSettings$Kind;->SLIDER:Lru/stalker/anomaly/GameSettings$Kind;

    const-string v29, "\u0414\u0430\u043b\u044c\u043d\u043e\u0441\u0442\u044c \u043e\u0441\u0432\u0435\u0449\u0435\u043d\u0438\u044f"

    const-string v30, "\u0421 \u043a\u0430\u043a\u043e\u0433\u043e \u0440\u0430\u0441\u0441\u0442\u043e\u044f\u043d\u0438\u044f \u0432\u0438\u0434\u043d\u044b \u043b\u0430\u043c\u043f\u044b \u0438 \u043a\u043e\u0441\u0442\u0440\u044b"

    const-string v24, "r2_slight_fade"

    const-string v27, "0.5"

    const/16 v28, 0x2

    invoke-direct/range {v23 .. v30}, Lru/stalker/anomaly/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/anomaly/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static/range {v23 .. v23}, Lru/stalker/anomaly/GameSettings;->add(Lru/stalker/anomaly/GameSettings$Opt;)Lru/stalker/anomaly/GameSettings$Opt;

    move-result-object v1

    const v6, 0x3e4ccccd    # 0.2f

    const/high16 v8, 0x3f800000    # 1.0f

    .line 191
    invoke-virtual {v1, v6, v8}, Lru/stalker/anomaly/GameSettings$Opt;->range(FF)Lru/stalker/anomaly/GameSettings$Opt;

    .line 192
    new-instance v23, Lru/stalker/anomaly/GameSettings$Opt;

    sget-object v26, Lru/stalker/anomaly/GameSettings$Kind;->TOGGLE:Lru/stalker/anomaly/GameSettings$Kind;

    const-string v29, "\u0424\u043e\u043d\u0430\u0440\u0438 \u0443 \u0441\u0442\u0430\u043b\u043a\u0435\u0440\u043e\u0432"

    const-string v30, "\u0421\u0442\u0430\u043b\u043a\u0435\u0440\u044b \u043d\u043e\u0447\u044c\u044e \u0441\u0432\u0435\u0442\u044f\u0442 \u043d\u0430\u0441\u0442\u043e\u044f\u0449\u0438\u043c\u0438 \u0444\u043e\u043d\u0430\u0440\u044f\u043c\u0438"

    const-string v24, "ai_use_torch_dynamic_lights"

    const-string v27, "on"

    invoke-direct/range {v23 .. v30}, Lru/stalker/anomaly/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/anomaly/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static/range {v23 .. v23}, Lru/stalker/anomaly/GameSettings;->add(Lru/stalker/anomaly/GameSettings$Opt;)Lru/stalker/anomaly/GameSettings$Opt;

    move-result-object v1

    .line 193
    invoke-virtual {v1, v0, v2}, Lru/stalker/anomaly/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/anomaly/GameSettings$Opt;

    .line 197
    new-instance v23, Lru/stalker/anomaly/GameSettings$Opt;

    sget-object v26, Lru/stalker/anomaly/GameSettings$Kind;->TOGGLE:Lru/stalker/anomaly/GameSettings$Kind;

    const-string v29, "\u041a\u0430\u0440\u0442\u0438\u043d\u043a\u0430 \u0432\u043d\u0443\u0442\u0440\u0438 3D-\u043f\u0440\u0438\u0446\u0435\u043b\u0430"

    const-string v30, "\u0412\u044b\u043a\u043b\u044e\u0447\u0438\u0442\u0435 \u0434\u043b\u044f \u043f\u043b\u0430\u0432\u043d\u043e\u0441\u0442\u0438. \u0415\u0441\u043b\u0438 \u0432 \u043f\u0440\u0438\u0446\u0435\u043b\u0435 \u0441\u0442\u0430\u043b\u043e \u0442\u0435\u043c\u043d\u043e, \u0432\u043a\u043b\u044e\u0447\u0438\u0442\u0435 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0443 \u0441\u043d\u043e\u0432\u0430."

    const-string v24, "g_3d_scopes"

    const/16 v25, 0x2

    const-string v27, "1"

    const/16 v28, 0x0

    invoke-direct/range {v23 .. v30}, Lru/stalker/anomaly/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/anomaly/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static/range {v23 .. v23}, Lru/stalker/anomaly/GameSettings;->add(Lru/stalker/anomaly/GameSettings$Opt;)Lru/stalker/anomaly/GameSettings$Opt;

    move-result-object v1

    move-object/from16 v6, v21

    move-object/from16 v9, v22

    filled-new-array {v9, v6}, [Ljava/lang/String;

    move-result-object v10

    .line 199
    invoke-virtual {v1, v10, v2}, Lru/stalker/anomaly/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/anomaly/GameSettings$Opt;

    .line 200
    new-instance v21, Lru/stalker/anomaly/GameSettings$Opt;

    sget-object v24, Lru/stalker/anomaly/GameSettings$Kind;->TOGGLE:Lru/stalker/anomaly/GameSettings$Kind;

    const-string v27, "\u0420\u0430\u0437\u043c\u044b\u0442\u0438\u0435 \u0432\u0434\u0430\u043b\u0438"

    const-string v28, "\u0414\u0430\u043b\u044c\u043d\u0438\u0439 \u043f\u043b\u0430\u043d \u043c\u044f\u0433\u043a\u043e \u0440\u0430\u0437\u043c\u044b\u0442, \u043a\u0430\u043a \u0432 \u043e\u0431\u044a\u0435\u043a\u0442\u0438\u0432\u0435"

    const-string v22, "r2_dof_enable"

    const/16 v23, 0x2

    const-string v25, "on"

    const/16 v26, 0x2

    invoke-direct/range {v21 .. v28}, Lru/stalker/anomaly/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/anomaly/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static/range {v21 .. v21}, Lru/stalker/anomaly/GameSettings;->add(Lru/stalker/anomaly/GameSettings$Opt;)Lru/stalker/anomaly/GameSettings$Opt;

    move-result-object v1

    .line 201
    invoke-virtual {v1, v0, v2}, Lru/stalker/anomaly/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/anomaly/GameSettings$Opt;

    .line 202
    new-instance v21, Lru/stalker/anomaly/GameSettings$Opt;

    sget-object v24, Lru/stalker/anomaly/GameSettings$Kind;->CHOICE:Lru/stalker/anomaly/GameSettings$Kind;

    const-string v27, "\u041e\u0442\u0440\u0430\u0436\u0435\u043d\u0438\u044f \u0432 \u0432\u043e\u0434\u0435"

    const-string v28, "\u0427\u0442\u043e \u043e\u0442\u0440\u0430\u0436\u0430\u0435\u0442\u0441\u044f \u0432 \u043b\u0443\u0436\u0430\u0445 \u0438 \u043e\u0437\u0451\u0440\u0430\u0445"

    const-string v22, "r3_water_refl"

    const-string v25, "st_opt_high"

    invoke-direct/range {v21 .. v28}, Lru/stalker/anomaly/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/anomaly/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static/range {v21 .. v21}, Lru/stalker/anomaly/GameSettings;->add(Lru/stalker/anomaly/GameSettings$Opt;)Lru/stalker/anomaly/GameSettings$Opt;

    move-result-object v1

    const-string v10, "st_opt_ultra"

    filled-new-array {v4, v5, v7, v12, v10}, [Ljava/lang/String;

    move-result-object v4

    const-string v5, "\u0412\u044b\u0441\u043e\u043a\u0438\u0435"

    const-string v7, "\u0423\u043b\u044c\u0442\u0440\u0430"

    const-string v10, "\u041d\u0438\u0437\u043a\u0438\u0435"

    const-string v11, "\u0421\u0440\u0435\u0434\u043d\u0438\u0435"

    filled-new-array {v3, v10, v11, v5, v7}, [Ljava/lang/String;

    move-result-object v3

    .line 204
    invoke-virtual {v1, v4, v3}, Lru/stalker/anomaly/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/anomaly/GameSettings$Opt;

    .line 206
    new-instance v21, Lru/stalker/anomaly/GameSettings$Opt;

    sget-object v24, Lru/stalker/anomaly/GameSettings$Kind;->TOGGLE:Lru/stalker/anomaly/GameSettings$Kind;

    const-string v27, "\u041c\u043e\u043a\u0440\u044b\u0435 \u043f\u043e\u0432\u0435\u0440\u0445\u043d\u043e\u0441\u0442\u0438"

    const-string v28, "\u0412 \u0434\u043e\u0436\u0434\u044c \u0437\u0435\u043c\u043b\u044f \u0438 \u0441\u0442\u0435\u043d\u044b \u0431\u043b\u0435\u0441\u0442\u044f\u0442 \u043e\u0442 \u0432\u043e\u0434\u044b"

    const-string v22, "r3_dynamic_wet_surfaces"

    const-string v25, "on"

    invoke-direct/range {v21 .. v28}, Lru/stalker/anomaly/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/anomaly/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static/range {v21 .. v21}, Lru/stalker/anomaly/GameSettings;->add(Lru/stalker/anomaly/GameSettings$Opt;)Lru/stalker/anomaly/GameSettings$Opt;

    move-result-object v1

    .line 207
    invoke-virtual {v1, v0, v2}, Lru/stalker/anomaly/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/anomaly/GameSettings$Opt;

    .line 208
    new-instance v21, Lru/stalker/anomaly/GameSettings$Opt;

    sget-object v24, Lru/stalker/anomaly/GameSettings$Kind;->TOGGLE:Lru/stalker/anomaly/GameSettings$Kind;

    const-string v27, "\u0420\u0435\u043b\u044c\u0435\u0444 \u043f\u043e\u0432\u0435\u0440\u0445\u043d\u043e\u0441\u0442\u0435\u0439"

    const-string v28, "\u041a\u0438\u0440\u043f\u0438\u0447\u0438 \u0438 \u043a\u0430\u043c\u043d\u0438 \u0432\u044b\u0433\u043b\u044f\u0434\u044f\u0442 \u0432\u044b\u043f\u0443\u043a\u043b\u044b\u043c\u0438"

    const-string v22, "r2_steep_parallax"

    const-string v25, "on"

    invoke-direct/range {v21 .. v28}, Lru/stalker/anomaly/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/anomaly/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static/range {v21 .. v21}, Lru/stalker/anomaly/GameSettings;->add(Lru/stalker/anomaly/GameSettings$Opt;)Lru/stalker/anomaly/GameSettings$Opt;

    move-result-object v1

    .line 209
    invoke-virtual {v1, v0, v2}, Lru/stalker/anomaly/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/anomaly/GameSettings$Opt;

    .line 210
    new-instance v21, Lru/stalker/anomaly/GameSettings$Opt;

    sget-object v24, Lru/stalker/anomaly/GameSettings$Kind;->TOGGLE:Lru/stalker/anomaly/GameSettings$Kind;

    const-string v27, "\u041c\u044f\u0433\u043a\u0438\u0435 \u0447\u0430\u0441\u0442\u0438\u0446\u044b"

    const-string v28, "\u0414\u044b\u043c \u0438 \u043f\u044b\u043b\u044c \u0431\u0435\u0437 \u0440\u0435\u0437\u043a\u0438\u0445 \u043a\u0440\u0430\u0451\u0432 \u0443 \u0441\u0442\u0435\u043d \u0438 \u0437\u0435\u043c\u043b\u0438"

    const-string v22, "r2_soft_particles"

    const-string v25, "on"

    const/16 v26, 0x1

    invoke-direct/range {v21 .. v28}, Lru/stalker/anomaly/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/anomaly/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static/range {v21 .. v21}, Lru/stalker/anomaly/GameSettings;->add(Lru/stalker/anomaly/GameSettings$Opt;)Lru/stalker/anomaly/GameSettings$Opt;

    move-result-object v1

    .line 211
    invoke-virtual {v1, v0, v2}, Lru/stalker/anomaly/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/anomaly/GameSettings$Opt;

    .line 212
    new-instance v21, Lru/stalker/anomaly/GameSettings$Opt;

    sget-object v24, Lru/stalker/anomaly/GameSettings$Kind;->TOGGLE:Lru/stalker/anomaly/GameSettings$Kind;

    const-string v27, "\u041c\u044f\u0433\u043a\u0430\u044f \u0432\u043e\u0434\u0430"

    const-string v28, "\u041f\u043b\u0430\u0432\u043d\u044b\u0439 \u043a\u0440\u0430\u0439 \u0432\u043e\u0434\u044b \u0443 \u0431\u0435\u0440\u0435\u0433\u0430"

    const-string v22, "r2_soft_water"

    const-string v25, "on"

    invoke-direct/range {v21 .. v28}, Lru/stalker/anomaly/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/anomaly/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static/range {v21 .. v21}, Lru/stalker/anomaly/GameSettings;->add(Lru/stalker/anomaly/GameSettings$Opt;)Lru/stalker/anomaly/GameSettings$Opt;

    move-result-object v1

    .line 213
    invoke-virtual {v1, v0, v2}, Lru/stalker/anomaly/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/anomaly/GameSettings$Opt;

    .line 214
    new-instance v21, Lru/stalker/anomaly/GameSettings$Opt;

    sget-object v24, Lru/stalker/anomaly/GameSettings$Kind;->TOGGLE:Lru/stalker/anomaly/GameSettings$Kind;

    const-string v27, "\u0423\u043f\u0440\u043e\u0449\u0451\u043d\u043d\u043e\u0435 \u0441\u0432\u0435\u0447\u0435\u043d\u0438\u0435"

    const-string v28, "\u0412\u043a\u043b\u044e\u0447\u0435\u043d\u043e \u2014 \u0441\u0432\u0435\u0447\u0435\u043d\u0438\u0435 \u044f\u0440\u043a\u0438\u0445 \u043c\u0435\u0441\u0442 \u0434\u0435\u0448\u0435\u0432\u043b\u0435, \u043d\u043e \u0433\u0440\u0443\u0431\u0435\u0435"

    const-string v22, "r2_ls_bloom_fast"

    const-string v25, "off"

    invoke-direct/range {v21 .. v28}, Lru/stalker/anomaly/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/anomaly/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static/range {v21 .. v21}, Lru/stalker/anomaly/GameSettings;->add(Lru/stalker/anomaly/GameSettings$Opt;)Lru/stalker/anomaly/GameSettings$Opt;

    move-result-object v1

    .line 215
    invoke-virtual {v1, v0, v2}, Lru/stalker/anomaly/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/anomaly/GameSettings$Opt;

    move-result-object v1

    invoke-virtual {v1}, Lru/stalker/anomaly/GameSettings$Opt;->cheapOn()Lru/stalker/anomaly/GameSettings$Opt;

    .line 216
    new-instance v21, Lru/stalker/anomaly/GameSettings$Opt;

    sget-object v24, Lru/stalker/anomaly/GameSettings$Kind;->SLIDER:Lru/stalker/anomaly/GameSettings$Kind;

    const-string v27, "\u041a\u0430\u043f\u043b\u0438 \u0434\u043e\u0436\u0434\u044f"

    const-string v28, "\u0415\u0441\u043b\u0438 \u0434\u043e\u0436\u0434\u044c \u043c\u0435\u0448\u0430\u0435\u0442 \u0432\u0438\u0434\u0435\u0442\u044c \u2014 \u0443\u043c\u0435\u043d\u044c\u0448\u0438\u0442\u0435 \u0438\u043b\u0438 \u0443\u0431\u0435\u0440\u0438\u0442\u0435 \u0441\u043e\u0432\u0441\u0435\u043c"

    const-string v22, "r__rain_drops"

    const-string v25, "1."

    invoke-direct/range {v21 .. v28}, Lru/stalker/anomaly/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/anomaly/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static/range {v21 .. v21}, Lru/stalker/anomaly/GameSettings;->add(Lru/stalker/anomaly/GameSettings$Opt;)Lru/stalker/anomaly/GameSettings$Opt;

    move-result-object v1

    const/4 v3, 0x0

    .line 217
    invoke-virtual {v1, v3, v8}, Lru/stalker/anomaly/GameSettings$Opt;->range(FF)Lru/stalker/anomaly/GameSettings$Opt;

    .line 218
    new-instance v21, Lru/stalker/anomaly/GameSettings$Opt;

    sget-object v24, Lru/stalker/anomaly/GameSettings$Kind;->SLIDER:Lru/stalker/anomaly/GameSettings$Kind;

    const-string v27, "\u0414\u0430\u043b\u044c\u043d\u043e\u0441\u0442\u044c \u0447\u0430\u0441\u0442\u0438\u0446"

    const-string v28, "\u0418\u0441\u043a\u0440\u044b, \u0434\u044b\u043c \u0438 \u0430\u043d\u043e\u043c\u0430\u043b\u0438\u0438 \u0432\u0438\u0434\u043d\u044b \u0438\u0437\u0434\u0430\u043b\u0435\u043a\u0430"

    const-string v22, "r2_ls_squality"

    const-string v25, "1."

    invoke-direct/range {v21 .. v28}, Lru/stalker/anomaly/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/anomaly/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static/range {v21 .. v21}, Lru/stalker/anomaly/GameSettings;->add(Lru/stalker/anomaly/GameSettings$Opt;)Lru/stalker/anomaly/GameSettings$Opt;

    move-result-object v1

    const/high16 v3, 0x3f000000    # 0.5f

    .line 219
    invoke-virtual {v1, v3, v8}, Lru/stalker/anomaly/GameSettings$Opt;->range(FF)Lru/stalker/anomaly/GameSettings$Opt;

    .line 222
    new-instance v21, Lru/stalker/anomaly/GameSettings$Opt;

    sget-object v24, Lru/stalker/anomaly/GameSettings$Kind;->SLIDER:Lru/stalker/anomaly/GameSettings$Kind;

    const-string v27, "\u042f\u0440\u043a\u043e\u0441\u0442\u044c"

    const-string v28, "\u041e\u0431\u0449\u0430\u044f \u044f\u0440\u043a\u043e\u0441\u0442\u044c \u043a\u0430\u0440\u0442\u0438\u043d\u043a\u0438"

    const-string v22, "rs_c_brightness"

    const/16 v23, 0x3

    const-string v25, "1."

    const/16 v26, 0x0

    invoke-direct/range {v21 .. v28}, Lru/stalker/anomaly/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/anomaly/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static/range {v21 .. v21}, Lru/stalker/anomaly/GameSettings;->add(Lru/stalker/anomaly/GameSettings$Opt;)Lru/stalker/anomaly/GameSettings$Opt;

    move-result-object v1

    const v3, 0x3fa66666    # 1.3f

    const v4, 0x3f4ccccd    # 0.8f

    .line 223
    invoke-virtual {v1, v4, v3}, Lru/stalker/anomaly/GameSettings$Opt;->range(FF)Lru/stalker/anomaly/GameSettings$Opt;

    move-result-object v1

    move-object/from16 v3, v20

    invoke-virtual {v1, v3}, Lru/stalker/anomaly/GameSettings$Opt;->unit(Ljava/lang/String;)Lru/stalker/anomaly/GameSettings$Opt;

    .line 224
    new-instance v20, Lru/stalker/anomaly/GameSettings$Opt;

    sget-object v23, Lru/stalker/anomaly/GameSettings$Kind;->SLIDER:Lru/stalker/anomaly/GameSettings$Kind;

    const-string v26, "\u041a\u043e\u043d\u0442\u0440\u0430\u0441\u0442"

    const-string v27, "\u0420\u0430\u0437\u043d\u0438\u0446\u0430 \u043c\u0435\u0436\u0434\u0443 \u0441\u0432\u0435\u0442\u043b\u044b\u043c \u0438 \u0442\u0451\u043c\u043d\u044b\u043c"

    const-string v21, "rs_c_contrast"

    const/16 v22, 0x3

    const-string v24, "1."

    const/16 v25, 0x0

    invoke-direct/range {v20 .. v27}, Lru/stalker/anomaly/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/anomaly/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static/range {v20 .. v20}, Lru/stalker/anomaly/GameSettings;->add(Lru/stalker/anomaly/GameSettings$Opt;)Lru/stalker/anomaly/GameSettings$Opt;

    move-result-object v1

    const v5, 0x3fa66666    # 1.3f

    .line 225
    invoke-virtual {v1, v4, v5}, Lru/stalker/anomaly/GameSettings$Opt;->range(FF)Lru/stalker/anomaly/GameSettings$Opt;

    move-result-object v1

    invoke-virtual {v1, v3}, Lru/stalker/anomaly/GameSettings$Opt;->unit(Ljava/lang/String;)Lru/stalker/anomaly/GameSettings$Opt;

    .line 226
    new-instance v20, Lru/stalker/anomaly/GameSettings$Opt;

    sget-object v23, Lru/stalker/anomaly/GameSettings$Kind;->SLIDER:Lru/stalker/anomaly/GameSettings$Kind;

    const-string v26, "\u0413\u0430\u043c\u043c\u0430"

    const-string v27, "\u0421\u0432\u0435\u0442\u043b\u0435\u0435 \u0442\u0435\u043d\u0438 \u0431\u0435\u0437 \u043f\u0435\u0440\u0435\u0441\u0432\u0435\u0442\u0430 \u044f\u0440\u043a\u0438\u0445 \u043c\u0435\u0441\u0442. \u0415\u0441\u043b\u0438 \u0442\u0435\u043c\u043d\u043e \u2014 \u0441\u043d\u0430\u0447\u0430\u043b\u0430 \u0435\u0451"

    const-string v21, "rs_c_gamma"

    const-string v24, "1."

    invoke-direct/range {v20 .. v27}, Lru/stalker/anomaly/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/anomaly/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static/range {v20 .. v20}, Lru/stalker/anomaly/GameSettings;->add(Lru/stalker/anomaly/GameSettings$Opt;)Lru/stalker/anomaly/GameSettings$Opt;

    move-result-object v1

    const v5, 0x3fb33333    # 1.4f

    .line 227
    invoke-virtual {v1, v4, v5}, Lru/stalker/anomaly/GameSettings$Opt;->range(FF)Lru/stalker/anomaly/GameSettings$Opt;

    move-result-object v1

    invoke-virtual {v1, v3}, Lru/stalker/anomaly/GameSettings$Opt;->unit(Ljava/lang/String;)Lru/stalker/anomaly/GameSettings$Opt;

    .line 229
    new-instance v20, Lru/stalker/anomaly/GameSettings$Opt;

    sget-object v23, Lru/stalker/anomaly/GameSettings$Kind;->SLIDER:Lru/stalker/anomaly/GameSettings$Kind;

    const-string v26, "\u042d\u043a\u0441\u043f\u043e\u0437\u0438\u0446\u0438\u044f"

    const-string v27, "\u0414\u0438\u043d\u0430\u043c\u0438\u0447\u0435\u0441\u043a\u043e\u0435 \u043e\u0441\u0432\u0435\u0449\u0435\u043d\u0438\u0435: \u0441\u0432\u0435\u0442\u043b\u0435\u0435 \u0438\u043b\u0438 \u0442\u0435\u043c\u043d\u0435\u0435 \u0432\u0435\u0441\u044c \u043a\u0430\u0434\u0440. \u041d\u0430 \u0441\u0442\u0430\u0442\u0438\u043a\u0435 \u0438\u0441\u043f\u043e\u043b\u044c\u0437\u0443\u0439\u0442\u0435 \u00ab\u042f\u0440\u043a\u043e\u0441\u0442\u044c\u00bb \u0438 \u00ab\u0413\u0430\u043c\u043c\u0443\u00bb."

    const-string v21, "r__exposure"

    const-string v24, "1."

    invoke-direct/range {v20 .. v27}, Lru/stalker/anomaly/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/anomaly/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static/range {v20 .. v20}, Lru/stalker/anomaly/GameSettings;->add(Lru/stalker/anomaly/GameSettings$Opt;)Lru/stalker/anomaly/GameSettings$Opt;

    move-result-object v1

    const/high16 v5, 0x3f000000    # 0.5f

    const/high16 v7, 0x40000000    # 2.0f

    .line 230
    invoke-virtual {v1, v5, v7}, Lru/stalker/anomaly/GameSettings$Opt;->range(FF)Lru/stalker/anomaly/GameSettings$Opt;

    move-result-object v1

    invoke-virtual {v1, v3}, Lru/stalker/anomaly/GameSettings$Opt;->unit(Ljava/lang/String;)Lru/stalker/anomaly/GameSettings$Opt;

    .line 231
    new-instance v20, Lru/stalker/anomaly/GameSettings$Opt;

    sget-object v23, Lru/stalker/anomaly/GameSettings$Kind;->SLIDER:Lru/stalker/anomaly/GameSettings$Kind;

    const-string v26, "\u041d\u0430\u0441\u044b\u0449\u0435\u043d\u043d\u043e\u0441\u0442\u044c"

    const-string v27, "\u0414\u0438\u043d\u0430\u043c\u0438\u0447\u0435\u0441\u043a\u043e\u0435 \u043e\u0441\u0432\u0435\u0449\u0435\u043d\u0438\u0435: \u043c\u0435\u043d\u044c\u0448\u0435 \u2014 \u0431\u043b\u0451\u043a\u043b\u044b\u0435 \u0446\u0432\u0435\u0442\u0430, \u0431\u043e\u043b\u044c\u0448\u0435 \u2014 \u043d\u0430\u0441\u044b\u0449\u0435\u043d\u043d\u044b\u0435."

    const-string v21, "r__saturation"

    const-string v24, "1."

    invoke-direct/range {v20 .. v27}, Lru/stalker/anomaly/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/anomaly/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static/range {v20 .. v20}, Lru/stalker/anomaly/GameSettings;->add(Lru/stalker/anomaly/GameSettings$Opt;)Lru/stalker/anomaly/GameSettings$Opt;

    move-result-object v1

    const/4 v5, 0x0

    const/high16 v7, 0x40000000    # 2.0f

    .line 232
    invoke-virtual {v1, v5, v7}, Lru/stalker/anomaly/GameSettings$Opt;->range(FF)Lru/stalker/anomaly/GameSettings$Opt;

    move-result-object v1

    invoke-virtual {v1, v3}, Lru/stalker/anomaly/GameSettings$Opt;->unit(Ljava/lang/String;)Lru/stalker/anomaly/GameSettings$Opt;

    .line 233
    new-instance v10, Lru/stalker/anomaly/GameSettings$Opt;

    sget-object v13, Lru/stalker/anomaly/GameSettings$Kind;->SLIDER:Lru/stalker/anomaly/GameSettings$Kind;

    const-string v16, "\u0422\u043e\u043d \u043a\u0430\u0434\u0440\u0430"

    const-string v17, "\u0414\u0438\u043d\u0430\u043c\u0438\u0447\u0435\u0441\u043a\u043e\u0435 \u043e\u0441\u0432\u0435\u0449\u0435\u043d\u0438\u0435: \u0431\u043e\u043b\u044c\u0448\u0435 \u2014 \u0441\u0432\u0435\u0442\u043b\u0435\u0435 \u0442\u0435\u043d\u0438."

    const-string v11, "r__gamma"

    const/4 v12, 0x3

    const-string v14, "1."

    const/4 v15, 0x0

    invoke-direct/range {v10 .. v17}, Lru/stalker/anomaly/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/anomaly/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static {v10}, Lru/stalker/anomaly/GameSettings;->add(Lru/stalker/anomaly/GameSettings$Opt;)Lru/stalker/anomaly/GameSettings$Opt;

    move-result-object v1

    const v5, 0x400ccccd    # 2.2f

    const/high16 v7, 0x3f000000    # 0.5f

    .line 234
    invoke-virtual {v1, v7, v5}, Lru/stalker/anomaly/GameSettings$Opt;->range(FF)Lru/stalker/anomaly/GameSettings$Opt;

    move-result-object v1

    invoke-virtual {v1, v3}, Lru/stalker/anomaly/GameSettings$Opt;->unit(Ljava/lang/String;)Lru/stalker/anomaly/GameSettings$Opt;

    .line 235
    new-instance v10, Lru/stalker/anomaly/GameSettings$Opt;

    sget-object v13, Lru/stalker/anomaly/GameSettings$Kind;->CHOICE:Lru/stalker/anomaly/GameSettings$Kind;

    const-string v16, "\u041f\u0435\u0440\u0435\u043a\u0440\u0435\u0441\u0442\u0438\u0435"

    const-string v17, "\u041a\u0440\u0435\u0441\u0442, \u043a\u0430\u043a \u0432 \u043e\u0440\u0438\u0433\u0438\u043d\u0430\u043b\u0435, \u0438\u043b\u0438 \u0430\u043a\u043a\u0443\u0440\u0430\u0442\u043d\u0430\u044f \u0442\u043e\u0447\u043a\u0430 \u0432 \u0446\u0435\u043d\u0442\u0440\u0435 \u044d\u043a\u0440\u0430\u043d\u0430"

    const-string v11, "hud_crosshair_style"

    const-string v14, "0"

    invoke-direct/range {v10 .. v17}, Lru/stalker/anomaly/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/anomaly/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static {v10}, Lru/stalker/anomaly/GameSettings;->add(Lru/stalker/anomaly/GameSettings$Opt;)Lru/stalker/anomaly/GameSettings$Opt;

    move-result-object v1

    filled-new-array {v9, v6}, [Ljava/lang/String;

    move-result-object v3

    const-string v5, "\u041a\u0440\u0435\u0441\u0442"

    const-string v6, "\u0422\u043e\u0447\u043a\u0430"

    filled-new-array {v5, v6}, [Ljava/lang/String;

    move-result-object v5

    .line 237
    invoke-virtual {v1, v3, v5}, Lru/stalker/anomaly/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/anomaly/GameSettings$Opt;

    .line 238
    new-instance v6, Lru/stalker/anomaly/GameSettings$Opt;

    sget-object v9, Lru/stalker/anomaly/GameSettings$Kind;->CHOICE:Lru/stalker/anomaly/GameSettings$Kind;

    const-string v12, "\u0420\u0430\u0437\u043c\u0435\u0440 \u0442\u0435\u043a\u0441\u0442\u0430"

    const-string v13, "\u0420\u0435\u043f\u043b\u0438\u043a\u0438 \u0432 \u0440\u0430\u0437\u0433\u043e\u0432\u043e\u0440\u0435, \u0437\u0430\u0434\u0430\u043d\u0438\u044f \u0438 \u043e\u043f\u0438\u0441\u0430\u043d\u0438\u044f \u043f\u0440\u0435\u0434\u043c\u0435\u0442\u043e\u0432 \u2014 \u043a\u0440\u0443\u043f\u043d\u0435\u0435, \u0447\u0438\u0442\u0430\u0442\u044c \u0441 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430 \u0443\u0434\u043e\u0431\u043d\u0435\u0435"

    const-string v7, "ui_text_scale"

    const/4 v8, 0x3

    const-string v10, "1."

    const/4 v11, 0x0

    invoke-direct/range {v6 .. v13}, Lru/stalker/anomaly/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/anomaly/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static {v6}, Lru/stalker/anomaly/GameSettings;->add(Lru/stalker/anomaly/GameSettings$Opt;)Lru/stalker/anomaly/GameSettings$Opt;

    move-result-object v1

    const-string v3, "1.75"

    const-string v5, "2."

    const-string v6, "1."

    const-string v7, "1.25"

    const-string v8, "1.5"

    filled-new-array {v6, v7, v8, v3, v5}, [Ljava/lang/String;

    move-result-object v3

    const-string v5, "\u041e\u0447\u0435\u043d\u044c \u043a\u0440\u0443\u043f\u043d\u044b\u0439"

    const-string v6, "\u041c\u0430\u043a\u0441\u0438\u043c\u0443\u043c"

    const-string v7, "\u041e\u0431\u044b\u0447\u043d\u044b\u0439"

    const-string v8, "\u041a\u0440\u0443\u043f\u043d\u0435\u0435"

    const-string v9, "\u041a\u0440\u0443\u043f\u043d\u044b\u0439"

    filled-new-array {v7, v8, v9, v5, v6}, [Ljava/lang/String;

    move-result-object v5

    .line 240
    invoke-virtual {v1, v3, v5}, Lru/stalker/anomaly/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/anomaly/GameSettings$Opt;

    .line 241
    new-instance v6, Lru/stalker/anomaly/GameSettings$Opt;

    sget-object v9, Lru/stalker/anomaly/GameSettings$Kind;->SLIDER:Lru/stalker/anomaly/GameSettings$Kind;

    const-string v12, "\u0423\u0433\u043e\u043b \u043e\u0431\u0437\u043e\u0440\u0430"

    const-string v13, "\u0428\u0438\u0440\u0435 \u2014 \u0431\u043e\u043b\u044c\u0448\u0435 \u0432\u0438\u0434\u043d\u043e \u043f\u043e \u043a\u0440\u0430\u044f\u043c \u0448\u0438\u0440\u043e\u043a\u043e\u0433\u043e \u044d\u043a\u0440\u0430\u043d\u0430"

    const-string v7, "fov"

    const/4 v8, 0x3

    const-string v10, "67.5"

    const/4 v11, 0x1

    invoke-direct/range {v6 .. v13}, Lru/stalker/anomaly/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/anomaly/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static {v6}, Lru/stalker/anomaly/GameSettings;->add(Lru/stalker/anomaly/GameSettings$Opt;)Lru/stalker/anomaly/GameSettings$Opt;

    move-result-object v1

    const/high16 v3, 0x425c0000    # 55.0f

    const/high16 v5, 0x42b40000    # 90.0f

    .line 242
    invoke-virtual {v1, v3, v5}, Lru/stalker/anomaly/GameSettings$Opt;->range(FF)Lru/stalker/anomaly/GameSettings$Opt;

    move-result-object v1

    const-string v3, "\u00b0"

    invoke-virtual {v1, v3}, Lru/stalker/anomaly/GameSettings$Opt;->unit(Ljava/lang/String;)Lru/stalker/anomaly/GameSettings$Opt;

    .line 243
    new-instance v5, Lru/stalker/anomaly/GameSettings$Opt;

    sget-object v8, Lru/stalker/anomaly/GameSettings$Kind;->SLIDER:Lru/stalker/anomaly/GameSettings$Kind;

    const-string v11, "\u0423\u0433\u043e\u043b \u043e\u0431\u0437\u043e\u0440\u0430 \u0440\u0443\u043a"

    const-string v12, "\u041c\u0435\u043d\u044c\u0448\u0435 \u2014 \u043e\u0440\u0443\u0436\u0438\u0435 \u0438 \u0440\u0443\u043a\u0438 \u043a\u0440\u0443\u043f\u043d\u0435\u0435 \u0438 \u0431\u043b\u0438\u0436\u0435, \u0431\u043e\u043b\u044c\u0448\u0435 \u2014 \u0434\u0430\u043b\u044c\u0448\u0435 \u0438 \u043c\u0435\u043b\u044c\u0447\u0435"

    const-string v6, "hud_fov"

    const/4 v7, 0x3

    const-string v9, "0.45"

    const/4 v10, 0x0

    invoke-direct/range {v5 .. v12}, Lru/stalker/anomaly/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/anomaly/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static {v5}, Lru/stalker/anomaly/GameSettings;->add(Lru/stalker/anomaly/GameSettings$Opt;)Lru/stalker/anomaly/GameSettings$Opt;

    move-result-object v1

    const v3, 0x3e4ccccd    # 0.2f

    .line 244
    invoke-virtual {v1, v3, v4}, Lru/stalker/anomaly/GameSettings$Opt;->range(FF)Lru/stalker/anomaly/GameSettings$Opt;

    .line 245
    new-instance v5, Lru/stalker/anomaly/GameSettings$Opt;

    sget-object v8, Lru/stalker/anomaly/GameSettings$Kind;->TOGGLE:Lru/stalker/anomaly/GameSettings$Kind;

    const-string v11, "\u041d\u0435\u0431\u043e"

    const-string v12, "\u00ab\u042f\u0441\u043d\u043e\u0435\u00bb \u2014 \u0447\u0430\u0449\u0435 \u0441\u043e\u043b\u043d\u0446\u0435 \u0438 \u0433\u043e\u043b\u0443\u0431\u043e\u0435 \u043d\u0435\u0431\u043e, \u0440\u0435\u0436\u0435 \u0442\u0443\u0447\u0438 \u0438 \u0434\u043e\u0436\u0434\u044c, \u0431\u0435\u0437 \u0433\u0440\u043e\u0437 \u0438 \u0442\u0443\u043c\u0430\u043d\u0430. \u00ab\u041a\u0430\u043a \u0432 \u043c\u043e\u0434\u0435\u00bb \u2014 \u043c\u0440\u0430\u0447\u043d\u0430\u044f \u043f\u043e\u0433\u043e\u0434\u0430 \u00ab\u0410\u043d\u043e\u043c\u0430\u043b\u0438\u0438\u00bb \u0438 \u0435\u0451 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438"

    const-string v6, "anomaly_sky"

    const-string v9, "off"

    invoke-direct/range {v5 .. v12}, Lru/stalker/anomaly/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/anomaly/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static {v5}, Lru/stalker/anomaly/GameSettings;->add(Lru/stalker/anomaly/GameSettings$Opt;)Lru/stalker/anomaly/GameSettings$Opt;

    move-result-object v1

    const-string v3, "\u041a\u0430\u043a \u0432 \u043c\u043e\u0434\u0435"

    const-string v4, "\u042f\u0441\u043d\u043e\u0435"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    .line 246
    invoke-virtual {v1, v0, v3}, Lru/stalker/anomaly/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/anomaly/GameSettings$Opt;

    .line 247
    new-instance v4, Lru/stalker/anomaly/GameSettings$Opt;

    sget-object v7, Lru/stalker/anomaly/GameSettings$Kind;->TOGGLE:Lru/stalker/anomaly/GameSettings$Kind;

    const-string v10, "\u041a\u041f\u041a \u0432 \u0440\u0443\u043a\u0435"

    const-string v11, "\u041a\u041f\u041a \u0434\u043e\u0441\u0442\u0430\u0451\u0442\u0441\u044f \u0432 \u0440\u0443\u043a\u0443, \u0435\u0433\u043e \u043e\u043a\u043d\u043e \u2014 \u043d\u0430 \u044d\u043a\u0440\u0430\u043d\u0435 \u041a\u041f\u041a. \u0412\u0435\u0434\u0438\u0442\u0435 \u043f\u0430\u043b\u044c\u0446\u0435\u043c, \u0447\u0442\u043e\u0431\u044b \u0434\u0432\u0438\u0433\u0430\u0442\u044c \u043a\u0443\u0440\u0441\u043e\u0440, \u043a\u0430\u0441\u0430\u043d\u0438\u0435 \u2014 \u043d\u0430\u0436\u0430\u0442\u0438\u0435. \u00ab\u041f\u0435\u0440\u0435\u0437\u0430\u0440\u044f\u0434\u043a\u0430\u00bb \u043e\u043f\u0443\u0441\u043a\u0430\u0435\u0442 \u0438 \u043f\u043e\u0434\u043d\u0438\u043c\u0430\u0435\u0442 \u041a\u041f\u041a"

    const-string v5, "g_3d_pda"

    const/4 v6, 0x3

    const-string v8, "off"

    const/4 v9, 0x0

    invoke-direct/range {v4 .. v11}, Lru/stalker/anomaly/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/anomaly/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static {v4}, Lru/stalker/anomaly/GameSettings;->add(Lru/stalker/anomaly/GameSettings$Opt;)Lru/stalker/anomaly/GameSettings$Opt;

    move-result-object v1

    .line 248
    invoke-virtual {v1, v0, v2}, Lru/stalker/anomaly/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/anomaly/GameSettings$Opt;

    .line 250
    new-instance v3, Lru/stalker/anomaly/GameSettings$Opt;

    sget-object v6, Lru/stalker/anomaly/GameSettings$Kind;->CHOICE:Lru/stalker/anomaly/GameSettings$Kind;

    const-string v9, "\u042f\u0437\u044b\u043a \u0438\u0433\u0440\u044b (Game language)"

    const-string v10, "\u042f\u0437\u044b\u043a \u0442\u0435\u043a\u0441\u0442\u043e\u0432 \u0432 \u0438\u0433\u0440\u0435. English \u2014 game texts in English (the launcher stays in Russian)"

    const-string v4, "g_language"

    const/4 v5, 0x3

    const-string v7, "rus"

    const/4 v8, 0x0

    invoke-direct/range {v3 .. v10}, Lru/stalker/anomaly/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/anomaly/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static {v3}, Lru/stalker/anomaly/GameSettings;->add(Lru/stalker/anomaly/GameSettings$Opt;)Lru/stalker/anomaly/GameSettings$Opt;

    move-result-object v1

    const-string v3, "rus"

    const-string v4, "eng"

    filled-new-array {v3, v4}, [Ljava/lang/String;

    move-result-object v3

    const-string v4, "\u0420\u0443\u0441\u0441\u043a\u0438\u0439"

    const-string v5, "English"

    filled-new-array {v4, v5}, [Ljava/lang/String;

    move-result-object v4

    .line 252
    invoke-virtual {v1, v3, v4}, Lru/stalker/anomaly/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/anomaly/GameSettings$Opt;

    .line 253
    new-instance v5, Lru/stalker/anomaly/GameSettings$Opt;

    sget-object v8, Lru/stalker/anomaly/GameSettings$Kind;->TOGGLE:Lru/stalker/anomaly/GameSettings$Kind;

    const-string v11, "\u0421\u0447\u0451\u0442\u0447\u0438\u043a \u043a\u0430\u0434\u0440\u043e\u0432"

    const-string v12, "\u041f\u043e\u043a\u0430\u0437\u044b\u0432\u0430\u0442\u044c \u0432 \u0438\u0433\u0440\u0435 \u0447\u0438\u0441\u043b\u043e \u043a\u0430\u0434\u0440\u043e\u0432 \u0432 \u0441\u0435\u043a\u0443\u043d\u0434\u0443"

    const-string v6, "rs_fps"

    const/4 v7, 0x3

    const-string v9, "off"

    const/4 v10, 0x0

    invoke-direct/range {v5 .. v12}, Lru/stalker/anomaly/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/anomaly/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static {v5}, Lru/stalker/anomaly/GameSettings;->add(Lru/stalker/anomaly/GameSettings$Opt;)Lru/stalker/anomaly/GameSettings$Opt;

    move-result-object v1

    .line 254
    invoke-virtual {v1, v0, v2}, Lru/stalker/anomaly/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/anomaly/GameSettings$Opt;

    .line 255
    new-instance v3, Lru/stalker/anomaly/GameSettings$Opt;

    sget-object v6, Lru/stalker/anomaly/GameSettings$Kind;->TOGGLE:Lru/stalker/anomaly/GameSettings$Kind;

    const-string v9, "\u0418\u043d\u0432\u0435\u0440\u0441\u0438\u044f \u043e\u0431\u0437\u043e\u0440\u0430 \u043f\u043e \u0432\u0435\u0440\u0442\u0438\u043a\u0430\u043b\u0438"

    const-string v10, "\u041f\u0430\u043b\u0435\u0446 \u0432\u0432\u0435\u0440\u0445 \u2014 \u0432\u0437\u0433\u043b\u044f\u0434 \u0432\u043d\u0438\u0437. \u0421\u043e\u0445\u0440\u0430\u043d\u044f\u0435\u0442\u0441\u044f \u0432 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430\u0445 \u0438\u0433\u0440\u044b \u0438 \u043d\u0435 \u0441\u0431\u0440\u0430\u0441\u044b\u0432\u0430\u0435\u0442\u0441\u044f \u043f\u0435\u0440\u0435\u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u043e\u0439 \u043c\u043e\u0434\u0430"

    const-string v4, "mouse_invert"

    const/4 v5, 0x3

    const-string v7, "off"

    const/4 v8, 0x0

    invoke-direct/range {v3 .. v10}, Lru/stalker/anomaly/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/anomaly/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static {v3}, Lru/stalker/anomaly/GameSettings;->add(Lru/stalker/anomaly/GameSettings$Opt;)Lru/stalker/anomaly/GameSettings$Opt;

    move-result-object v1

    .line 256
    invoke-virtual {v1, v0, v2}, Lru/stalker/anomaly/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/anomaly/GameSettings$Opt;

    .line 257
    new-instance v3, Lru/stalker/anomaly/GameSettings$Opt;

    sget-object v6, Lru/stalker/anomaly/GameSettings$Kind;->TOGGLE:Lru/stalker/anomaly/GameSettings$Kind;

    const-string v9, "\u0417\u0430\u0449\u0438\u0442\u0430 \u0438\u043d\u0442\u0435\u0440\u0444\u0435\u0439\u0441\u0430 \u043e\u0442 \u043f\u043e\u043b\u043e\u0441"

    const-string v10, "\u0418\u043d\u0442\u0435\u0440\u0444\u0435\u0439\u0441, \u0442\u0435\u043a\u0441\u0442 \u0438 \u0447\u0430\u0441\u0442\u0438\u0446\u044b \u043f\u043e\u043b\u0443\u0447\u0430\u044e\u0442 \u0441\u0432\u043e\u0439 \u0431\u0443\u0444\u0435\u0440 \u043d\u0430 \u043a\u0430\u0436\u0434\u044b\u0439 \u043a\u0430\u0434\u0440. \u041b\u0435\u0447\u0438\u0442 \u043f\u043e\u043b\u043e\u0441\u044b \u0438 \u0442\u0440\u0435\u0443\u0433\u043e\u043b\u044c\u043d\u0438\u043a\u0438 \u043f\u043e\u0432\u0435\u0440\u0445 \u043a\u0430\u0440\u0442\u0438\u043d\u043a\u0438. \u0412\u044b\u043a\u043b\u044e\u0447\u0430\u0439\u0442\u0435 \u0442\u043e\u043b\u044c\u043a\u043e \u0434\u043b\u044f \u0441\u0440\u0430\u0432\u043d\u0435\u043d\u0438\u044f"

    const-string v4, "r__dvb_safe"

    const-string v7, "on"

    invoke-direct/range {v3 .. v10}, Lru/stalker/anomaly/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/anomaly/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static {v3}, Lru/stalker/anomaly/GameSettings;->add(Lru/stalker/anomaly/GameSettings$Opt;)Lru/stalker/anomaly/GameSettings$Opt;

    move-result-object v1

    .line 258
    invoke-virtual {v1, v0, v2}, Lru/stalker/anomaly/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/anomaly/GameSettings$Opt;

    .line 271
    const-string v0, "\u0412\u044b\u0441\u043e\u043a\u043e"

    const-string v1, "\u041c\u0430\u043a\u0441\u0438\u043c\u0443\u043c"

    const-string v2, "\u042d\u043a\u043e\u043d\u043e\u043c\u043d\u043e"

    const-string v3, "\u0411\u0430\u043b\u0430\u043d\u0441"

    move-object/from16 v4, v19

    filled-new-array {v4, v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/GameSettings;->PRESET_NAMES:[Ljava/lang/String;

    .line 272
    const-string v0, "\u041a\u0430\u043a \u0432 \u043e\u0440\u0438\u0433\u0438\u043d\u0430\u043b\u0435"

    const-string v1, "\u041c\u043e\u0449\u043d\u044b\u0435 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u044b"

    const-string v2, "\u0421\u043b\u0430\u0431\u044b\u0435 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u044b"

    const-string v3, "\u041c\u0435\u043d\u044c\u0448\u0435 \u043d\u0430\u0433\u0440\u0435\u0432"

    const-string v4, "\u041a\u0440\u0430\u0441\u0438\u0432\u043e \u0438 \u0440\u043e\u0432\u043d\u043e"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/GameSettings;->PRESET_NOTES:[Ljava/lang/String;

    const/16 v0, 0x258

    const/4 v1, 0x0

    const/16 v2, 0x1e0

    .line 280
    filled-new-array {v2, v0, v1, v1, v1}, [I

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/GameSettings;->PRESET_RES:[I

    .line 284
    const-string v28, "r__optimize_shadow_geom"

    const-string v29, "r2_sunshafts_mode"

    const-string v1, "rs_vis_distance"

    const-string v2, "r__geometry_lod"

    const-string v3, "r__detail_density"

    const-string v4, "r__detail_radius"

    const-string v5, "r3_dynamic_wet_surfaces"

    const-string v6, "texture_lod"

    const-string v7, "r__tf_aniso"

    const-string v8, "r2_sun"

    const-string v9, "r2_sun_quality"

    const-string v10, "r2_smap_size"

    const-string v11, "r2_sun_details"

    const-string v12, "r2_ssao"

    const-string v13, "r2_sun_shafts"

    const-string v14, "r2_volumetric_lights"

    const-string v15, "r2_slight_fade"

    const-string v16, "ai_use_torch_dynamic_lights"

    const-string v17, "r2_dof_enable"

    const-string v18, "r3_water_refl"

    const-string v19, "r2_steep_parallax"

    const-string v20, "r2_soft_particles"

    const-string v21, "r2_soft_water"

    const-string v22, "r2_ls_bloom_fast"

    const-string v23, "r2_ls_squality"

    const-string v24, "r2_sun_shadows"

    const-string v25, "renderer"

    const-string v26, "r__optimize_static_geom"

    const-string v27, "r__optimize_dynamic_geom"

    filled-new-array/range {v1 .. v29}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/GameSettings;->PRESET_KEYS:[Ljava/lang/String;

    .line 293
    const-string v28, "on"

    const-string v29, "off"

    const-string v1, "0.4"

    const-string v2, "0.2"

    const-string v3, "0.9"

    const-string v4, "49"

    const-string v5, "off"

    const-string v6, "3"

    const-string v7, "1"

    const-string v8, "on"

    const-string v9, "st_opt_low"

    const-string v10, "1024"

    const-string v11, "off"

    const-string v12, "st_opt_off"

    const-string v13, "st_opt_off"

    const-string v14, "off"

    const-string v15, "0.2"

    const-string v16, "off"

    const-string v17, "off"

    const-string v18, "st_opt_off"

    const-string v19, "off"

    const-string v20, "off"

    const-string v21, "off"

    const-string v22, "off"

    const-string v23, "0.5"

    const-string v24, "off"

    const-string v25, "renderer_r1"

    const-string v26, "4"

    const-string v27, "4"

    filled-new-array/range {v1 .. v29}, [Ljava/lang/String;

    move-result-object v0

    const-string v28, "on"

    const-string v29, "off"

    const-string v1, "0.7"

    const-string v2, "0.4"

    const-string v3, "0.8"

    const-string v4, "49"

    const-string v5, "off"

    const-string v6, "2"

    const-string v7, "2"

    const-string v8, "on"

    const-string v9, "st_opt_low"

    const-string v10, "1024"

    const-string v11, "off"

    const-string v12, "st_opt_off"

    const-string v13, "st_opt_off"

    const-string v14, "off"

    const-string v15, "0.3"

    const-string v16, "off"

    const-string v17, "off"

    const-string v18, "st_opt_off"

    const-string v19, "off"

    const-string v20, "off"

    const-string v21, "off"

    const-string v22, "off"

    const-string v23, "0.75"

    const-string v24, "on"

    const-string v25, "renderer_r1"

    const-string v26, "3"

    const-string v27, "3"

    filled-new-array/range {v1 .. v29}, [Ljava/lang/String;

    move-result-object v1

    const-string v29, "on"

    const-string v30, "screen_space"

    const-string v2, "0.85"

    const-string v3, "0.6"

    const-string v4, "0.6"

    const-string v5, "49"

    const-string v6, "off"

    const-string v7, "1"

    const-string v8, "4"

    const-string v9, "on"

    const-string v10, "st_opt_low"

    const-string v11, "1536"

    const-string v12, "off"

    const-string v13, "st_opt_off"

    const-string v14, "st_opt_off"

    const-string v15, "off"

    const-string v16, "0.4"

    const-string v17, "on"

    const-string v18, "off"

    const-string v19, "st_opt_low"

    const-string v20, "off"

    const-string v21, "on"

    const-string v22, "on"

    const-string v23, "off"

    const-string v24, "0.85"

    const-string v25, "on"

    const-string v26, "renderer_r1"

    const-string v27, "2"

    const-string v28, "2"

    filled-new-array/range {v2 .. v30}, [Ljava/lang/String;

    move-result-object v2

    const-string v30, "on"

    const-string v31, "screen_space"

    const-string v3, "1."

    const-string v4, "0.75"

    const-string v5, "0.3"

    const-string v6, "49"

    const-string v7, "on"

    const-string v8, "1"

    const-string v9, "4"

    const-string v10, "on"

    const-string v11, "st_opt_medium"

    const-string v12, "2048"

    const-string v13, "off"

    const-string v14, "st_opt_high"

    const-string v15, "st_opt_medium"

    const-string v16, "on"

    const-string v17, "0.5"

    const-string v18, "on"

    const-string v19, "on"

    const-string v20, "st_opt_high"

    const-string v21, "on"

    const-string v22, "on"

    const-string v23, "on"

    const-string v24, "off"

    const-string v25, "1."

    const-string v26, "on"

    const-string v27, "renderer_r3"

    const-string v28, "1"

    const-string v29, "1"

    filled-new-array/range {v3 .. v31}, [Ljava/lang/String;

    move-result-object v3

    const-string v31, "off"

    const-string v32, "combined"

    const-string v4, "1.3"

    const-string v5, "1."

    const-string v6, "0.2"

    const-string v7, "100"

    const-string v8, "on"

    const-string v9, "0"

    const-string v10, "16"

    const-string v11, "on"

    const-string v12, "st_opt_high"

    const-string v13, "3072"

    const-string v14, "on"

    const-string v15, "st_opt_high"

    const-string v16, "st_opt_high"

    const-string v17, "on"

    const-string v18, "0.8"

    const-string v19, "on"

    const-string v20, "on"

    const-string v21, "st_opt_ultra"

    const-string v22, "on"

    const-string v23, "on"

    const-string v24, "on"

    const-string v25, "off"

    const-string v26, "1."

    const-string v27, "on"

    const-string v28, "renderer_r3"

    const-string v29, "0"

    const-string v30, "0"

    filled-new-array/range {v4 .. v32}, [Ljava/lang/String;

    move-result-object v4

    filled-new-array {v0, v1, v2, v3, v4}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/GameSettings;->PRESET_VALUES:[[Ljava/lang/String;

    .line 650
    const-string v0, "r2_sun_shafts"

    const-string v1, "r2_sunshafts_quality"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    filled-new-array {v0}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/GameSettings;->TWINS:[[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 743
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static add(Lru/stalker/anomaly/GameSettings$Opt;)Lru/stalker/anomaly/GameSettings$Opt;
    .locals 2

    .line 118
    sget-object v0, Lru/stalker/anomaly/GameSettings;->ALL:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lru/stalker/anomaly/GameSettings;->BY_KEY:Ljava/util/Map;

    iget-object v1, p0, Lru/stalker/anomaly/GameSettings$Opt;->key:Ljava/lang/String;

    invoke-interface {v0, v1, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-object p0
.end method

.method static applyPending(Landroid/content/Context;Ljava/io/File;)V
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 606
    invoke-static {p0}, Lru/stalker/anomaly/GameSettings;->pending(Landroid/content/Context;)Ljava/util/Map;

    move-result-object v0

    .line 607
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 608
    :cond_0
    invoke-static {p1, v0}, Lru/stalker/anomaly/GameSettings;->write(Ljava/io/File;Ljava/util/Map;)V

    .line 609
    invoke-static {p0}, Lru/stalker/anomaly/GameSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "gset_pending"

    invoke-interface {p0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method static capTextures(I)V
    .locals 6

    .line 663
    const-string v0, "texture_lod"

    invoke-static {v0}, Lru/stalker/anomaly/GameSettings;->opt(Ljava/lang/String;)Lru/stalker/anomaly/GameSettings$Opt;

    move-result-object v0

    if-eqz v0, :cond_4

    .line 664
    iget-object v1, v0, Lru/stalker/anomaly/GameSettings$Opt;->values:[Ljava/lang/String;

    if-nez v1, :cond_0

    goto :goto_2

    .line 665
    :cond_0
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    const/4 v3, 0x0

    move v4, v3

    .line 666
    :goto_0
    iget-object v5, v0, Lru/stalker/anomaly/GameSettings$Opt;->values:[Ljava/lang/String;

    array-length v5, v5

    if-ge v4, v5, :cond_2

    .line 668
    :try_start_0
    iget-object v5, v0, Lru/stalker/anomaly/GameSettings$Opt;->values:[Ljava/lang/String;

    aget-object v5, v5, v4

    invoke-static {v5}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v5
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_1

    :catch_0
    move v5, v3

    :goto_1
    if-lt v5, p0, :cond_1

    .line 669
    iget-object v5, v0, Lru/stalker/anomaly/GameSettings$Opt;->values:[Ljava/lang/String;

    aget-object v5, v5, v4

    invoke-interface {v1, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    iget-object v5, v0, Lru/stalker/anomaly/GameSettings$Opt;->names:[Ljava/lang/String;

    aget-object v5, v5, v4

    invoke-interface {v2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_1
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    .line 671
    :cond_2
    invoke-interface {v1}, Ljava/util/List;->size()I

    move-result p0

    iget-object v4, v0, Lru/stalker/anomaly/GameSettings$Opt;->values:[Ljava/lang/String;

    array-length v4, v4

    if-eq p0, v4, :cond_4

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result p0

    if-eqz p0, :cond_3

    goto :goto_2

    .line 672
    :cond_3
    new-array p0, v3, [Ljava/lang/String;

    invoke-interface {v1, p0}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object p0

    check-cast p0, [Ljava/lang/String;

    new-array v1, v3, [Ljava/lang/String;

    invoke-interface {v2, v1}, Ljava/util/List;->toArray([Ljava/lang/Object;)[Ljava/lang/Object;

    move-result-object v1

    check-cast v1, [Ljava/lang/String;

    invoke-virtual {v0, p0, v1}, Lru/stalker/anomaly/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/anomaly/GameSettings$Opt;

    :cond_4
    :goto_2
    return-void
.end method

.method static current(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 441
    invoke-static {p0}, Lru/stalker/anomaly/GameSettings;->pending(Landroid/content/Context;)Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    if-eqz p0, :cond_0

    return-object p0

    .line 443
    :cond_0
    invoke-static {p1}, Lru/stalker/anomaly/GameSettings;->userLtx(Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 444
    invoke-static {p0}, Lru/stalker/anomaly/GameSettings;->read(Ljava/io/File;)Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_2

    .line 445
    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_2

    return-object p0

    :cond_2
    return-object p3
.end method

.method static differsFromPreset(ILjava/lang/String;Ljava/lang/String;)Z
    .locals 4

    const/4 v0, 0x0

    if-gez p0, :cond_0

    return v0

    :cond_0
    move v1, v0

    .line 356
    :goto_0
    sget-object v2, Lru/stalker/anomaly/GameSettings;->PRESET_KEYS:[Ljava/lang/String;

    array-length v3, v2

    if-ge v1, v3, :cond_2

    .line 357
    aget-object v2, v2, v1

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    sget-object v0, Lru/stalker/anomaly/GameSettings;->PRESET_VALUES:[[Ljava/lang/String;

    aget-object p0, v0, p0

    aget-object p0, p0, v1

    invoke-static {p1, p2, p0}, Lru/stalker/anomaly/GameSettings;->same(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    xor-int/lit8 p0, p0, 0x1

    return p0

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    return v0
.end method

.method static fmt(F)Ljava/lang/String;
    .locals 3

    .line 737
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v1, "%.3f"

    invoke-static {v0, v1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 738
    :goto_0
    const-string v0, "."

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    const-string v1, "0"

    invoke-virtual {p0, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    goto :goto_0

    .line 739
    :cond_0
    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    add-int/lit8 v0, v0, -0x1

    invoke-virtual {p0, v2, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    :cond_1
    return-object p0
.end method

.method static fxRank(Ljava/lang/String;)I
    .locals 7

    const/4 v0, -0x1

    if-nez p0, :cond_0

    return v0

    .line 576
    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v1

    const/4 v2, 0x4

    const/4 v3, 0x3

    const/4 v4, 0x2

    const/4 v5, 0x1

    const/4 v6, 0x0

    sparse-switch v1, :sswitch_data_0

    :goto_0
    move p0, v0

    goto/16 :goto_1

    :sswitch_0
    const-string v1, "st_opt_off"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    goto :goto_0

    :cond_1
    const/16 p0, 0x8

    goto/16 :goto_1

    :sswitch_1
    const-string v1, "st_opt_low"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    goto :goto_0

    :cond_2
    const/4 p0, 0x7

    goto :goto_1

    :sswitch_2
    const-string v1, "st_opt_medium"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    goto :goto_0

    :cond_3
    const/4 p0, 0x6

    goto :goto_1

    :sswitch_3
    const-string v1, "off"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    goto :goto_0

    :cond_4
    const/4 p0, 0x5

    goto :goto_1

    :sswitch_4
    const-string v1, "on"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5

    goto :goto_0

    :cond_5
    move p0, v2

    goto :goto_1

    :sswitch_5
    const-string v1, "1"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6

    goto :goto_0

    :cond_6
    move p0, v3

    goto :goto_1

    :sswitch_6
    const-string v1, "0"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_7

    goto :goto_0

    :cond_7
    move p0, v4

    goto :goto_1

    :sswitch_7
    const-string v1, "st_opt_ultra"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_8

    goto :goto_0

    :cond_8
    move p0, v5

    goto :goto_1

    :sswitch_8
    const-string v1, "st_opt_high"

    invoke-virtual {p0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_9

    goto :goto_0

    :cond_9
    move p0, v6

    :goto_1
    packed-switch p0, :pswitch_data_0

    return v0

    :pswitch_0
    return v4

    :pswitch_1
    return v5

    :pswitch_2
    return v6

    :pswitch_3
    return v2

    :pswitch_4
    return v3

    nop

    :sswitch_data_0
    .sparse-switch
        -0x6bdd2034 -> :sswitch_8
        -0xf0e253e -> :sswitch_7
        0x30 -> :sswitch_6
        0x31 -> :sswitch_5
        0xddf -> :sswitch_4
        0x1ad6f -> :sswitch_3
        0x1f38af1f -> :sswitch_2
        0x2e11b3ea -> :sswitch_1
        0x2e11be05 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_1
        :pswitch_2
        :pswitch_0
        :pswitch_1
        :pswitch_2
    .end packed-switch
.end method

.method static gpuLoad(Ljava/util/Map;FI)F
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;FI)F"
        }
    .end annotation

    .line 386
    sget-object v0, Lru/stalker/anomaly/GameSettings;->ALL:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    move v3, v2

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lru/stalker/anomaly/GameSettings$Opt;

    .line 387
    iget v5, v4, Lru/stalker/anomaly/GameSettings$Opt;->cost:I

    if-nez v5, :cond_0

    goto :goto_0

    .line 388
    :cond_0
    iget v5, v4, Lru/stalker/anomaly/GameSettings$Opt;->cost:I

    iget v6, v4, Lru/stalker/anomaly/GameSettings$Opt;->cost:I

    mul-int/2addr v5, v6

    int-to-float v5, v5

    .line 389
    iget-object v6, v4, Lru/stalker/anomaly/GameSettings$Opt;->key:Ljava/lang/String;

    invoke-interface {p0, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v4, v6}, Lru/stalker/anomaly/GameSettings$Opt;->level(Ljava/lang/String;)F

    move-result v4

    mul-float/2addr v4, v5

    add-float/2addr v3, v4

    add-float/2addr v2, v5

    goto :goto_0

    :cond_1
    cmpl-float p0, v2, v1

    if-lez p0, :cond_2

    div-float/2addr v3, v2

    goto :goto_1

    :cond_2
    move v3, v1

    :goto_1
    const p0, 0x3fa66666    # 1.3f

    .line 394
    invoke-static {p0, p1}, Ljava/lang/Math;->min(FF)F

    move-result p0

    const p1, 0x3e19999a    # 0.15f

    invoke-static {p1, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    const/high16 p1, 0x3fa00000    # 1.25f

    if-gtz p2, :cond_3

    goto :goto_2

    :cond_3
    int-to-float p2, p2

    const/high16 v0, 0x42700000    # 60.0f

    div-float/2addr p2, v0

    .line 395
    invoke-static {p1, p2}, Ljava/lang/Math;->min(FF)F

    move-result p1

    :goto_2
    const/high16 p2, 0x3f400000    # 0.75f

    mul-float/2addr v3, p2

    const/high16 p2, 0x3e800000    # 0.25f

    add-float/2addr v3, p2

    const p2, 0x3f266666    # 0.65f

    mul-float/2addr p0, p2

    const p2, 0x3eb33333    # 0.35f

    add-float/2addr p0, p2

    mul-float/2addr v3, p0

    const p0, 0x3f0ccccd    # 0.55f

    mul-float/2addr p1, p0

    const p0, 0x3ee66666    # 0.45f

    add-float/2addr p1, p0

    mul-float/2addr v3, p1

    const p0, 0x3f8ccccd    # 1.1f

    div-float/2addr v3, p0

    const/high16 p0, 0x3f800000    # 1.0f

    .line 397
    invoke-static {p0, v3}, Ljava/lang/Math;->min(FF)F

    move-result p0

    invoke-static {v1, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0
.end method

.method static inPreset(Ljava/lang/String;)Z
    .locals 5

    .line 362
    sget-object v0, Lru/stalker/anomaly/GameSettings;->PRESET_KEYS:[Ljava/lang/String;

    array-length v1, v0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_1

    aget-object v4, v0, v3

    invoke-virtual {v4, p0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_0

    const/4 p0, 0x1

    return p0

    :cond_0
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_1
    return v2
.end method

.method static load(Landroid/content/Context;Ljava/io/File;)Ljava/util/Map;
    .locals 5
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/io/File;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 412
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 413
    sget-object v1, Lru/stalker/anomaly/GameSettings;->ALL:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/anomaly/GameSettings$Opt;

    iget-object v3, v2, Lru/stalker/anomaly/GameSettings$Opt;->key:Ljava/lang/String;

    iget-object v2, v2, Lru/stalker/anomaly/GameSettings$Opt;->def:Ljava/lang/String;

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 414
    :cond_0
    invoke-static {p1}, Lru/stalker/anomaly/GameSettings;->userLtx(Ljava/io/File;)Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 416
    invoke-static {p1}, Lru/stalker/anomaly/GameSettings;->read(Ljava/io/File;)Ljava/util/Map;

    move-result-object p1

    .line 417
    sget-object v1, Lru/stalker/anomaly/GameSettings;->ALL:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/anomaly/GameSettings$Opt;

    .line 418
    iget-object v3, v2, Lru/stalker/anomaly/GameSettings$Opt;->key:Ljava/lang/String;

    invoke-interface {p1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_1

    .line 419
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1

    iget-object v2, v2, Lru/stalker/anomaly/GameSettings$Opt;->key:Ljava/lang/String;

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 422
    :cond_2
    invoke-static {p0}, Lru/stalker/anomaly/GameSettings;->pending(Landroid/content/Context;)Ljava/util/Map;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    return-object v0
.end method

.method static loadName(F)Ljava/lang/String;
    .locals 1

    const v0, 0x3e99999a    # 0.3f

    cmpg-float v0, p0, v0

    if-gez v0, :cond_0

    .line 401
    const-string p0, "\u041b\u0451\u0433\u043a\u0430\u044f"

    return-object p0

    :cond_0
    const v0, 0x3f0ccccd    # 0.55f

    cmpg-float v0, p0, v0

    if-gez v0, :cond_1

    const-string p0, "\u0423\u043c\u0435\u0440\u0435\u043d\u043d\u0430\u044f"

    return-object p0

    :cond_1
    const v0, 0x3f47ae14    # 0.78f

    cmpg-float p0, p0, v0

    if-gez p0, :cond_2

    const-string p0, "\u0412\u044b\u0441\u043e\u043a\u0430\u044f"

    return-object p0

    :cond_2
    const-string p0, "\u041e\u0447\u0435\u043d\u044c \u0432\u044b\u0441\u043e\u043a\u0430\u044f"

    return-object p0
.end method

.method static matchPreset(Ljava/util/Map;)I
    .locals 6
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)I"
        }
    .end annotation

    const/4 v0, 0x0

    move v1, v0

    .line 344
    :goto_0
    sget-object v2, Lru/stalker/anomaly/GameSettings;->PRESET_VALUES:[[Ljava/lang/String;

    array-length v2, v2

    if-ge v1, v2, :cond_2

    const/4 v2, 0x1

    move v3, v0

    .line 346
    :goto_1
    sget-object v4, Lru/stalker/anomaly/GameSettings;->PRESET_KEYS:[Ljava/lang/String;

    array-length v5, v4

    if-ge v3, v5, :cond_0

    if-eqz v2, :cond_0

    .line 347
    aget-object v2, v4, v3

    invoke-interface {p0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    sget-object v5, Lru/stalker/anomaly/GameSettings;->PRESET_VALUES:[[Ljava/lang/String;

    aget-object v5, v5, v1

    aget-object v5, v5, v3

    invoke-static {v2, v4, v5}, Lru/stalker/anomaly/GameSettings;->same(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    :cond_0
    if-eqz v2, :cond_1

    return v1

    :cond_1
    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_2
    const/4 p0, -0x1

    return p0
.end method

.method static migrateBloomStrength(Landroid/content/Context;Ljava/io/File;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 472
    invoke-static {p0}, Lru/stalker/anomaly/GameSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const/4 v1, 0x0

    .line 473
    const-string v2, "bloom_scale_mig"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 474
    :cond_0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v1, 0x1

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 475
    invoke-static {p1}, Lru/stalker/anomaly/GameSettings;->read(Ljava/io/File;)Ljava/util/Map;

    move-result-object v0

    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 476
    const-string v2, "r2_ls_bloom_kernel_scale"

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_1

    .line 477
    const-string v4, "0.7"

    invoke-static {v3, v4}, Lru/stalker/anomaly/GameSettings;->sameNumber(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_2

    :cond_1
    const-string v3, "0.05"

    invoke-interface {v1, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 478
    :cond_2
    const-string v2, "on"

    const-string v3, "r2_ls_bloom_fast"

    invoke-interface {v0, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    invoke-virtual {v2, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_3

    invoke-static {p0}, Lru/stalker/anomaly/GameSettings;->pending(Landroid/content/Context;)Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    const-string p0, "off"

    invoke-interface {v1, v3, p0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 479
    :cond_3
    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result p0

    if-nez p0, :cond_4

    invoke-static {p1, v1}, Lru/stalker/anomaly/GameSettings;->write(Ljava/io/File;Ljava/util/Map;)V

    :cond_4
    :goto_0
    return-void
.end method

.method static migrateGamepadY(Landroid/content/Context;Ljava/io/File;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 453
    invoke-static {p0}, Lru/stalker/anomaly/GameSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const/4 v1, 0x0

    .line 456
    const-string v2, "gpad_y_mig2"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 457
    :cond_0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v1, 0x1

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 458
    invoke-static {p1}, Lru/stalker/anomaly/GameSettings;->read(Ljava/io/File;)Ljava/util/Map;

    move-result-object v0

    const-string v1, "gamepad_stick_sens_y"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 459
    const-string v2, "0.7"

    invoke-static {v0, v2}, Lru/stalker/anomaly/GameSettings;->sameNumber(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p0}, Lru/stalker/anomaly/GameSettings;->pending(Landroid/content/Context;)Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    .line 460
    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    .line 461
    const-string v0, "0.16"

    invoke-interface {p0, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 462
    invoke-static {p1, p0}, Lru/stalker/anomaly/GameSettings;->write(Ljava/io/File;Ljava/util/Map;)V

    :cond_1
    :goto_0
    return-void
.end method

.method static migrateHudFovDrift(Landroid/content/Context;Ljava/io/File;)V
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 488
    invoke-static {p0}, Lru/stalker/anomaly/GameSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const/4 v1, 0x0

    .line 489
    const-string v2, "hud_fov_drift_mig"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 490
    :cond_0
    invoke-static {p1}, Lru/stalker/anomaly/GameSettings;->read(Ljava/io/File;)Ljava/util/Map;

    move-result-object v1

    const-string v3, "hud_fov"

    invoke-interface {v1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Ljava/lang/String;

    if-eqz v1, :cond_1

    .line 491
    invoke-static {p0}, Lru/stalker/anomaly/GameSettings;->pending(Landroid/content/Context;)Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0, v3}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    .line 493
    :try_start_0
    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Double;->parseDouble(Ljava/lang/String;)D

    move-result-wide v4

    const-wide/high16 v6, 0x4059000000000000L    # 100.0

    mul-double/2addr v4, v6

    .line 494
    invoke-static {v4, v5}, Ljava/lang/Math;->rint(D)D

    move-result-wide v6

    sub-double/2addr v4, v6

    invoke-static {v4, v5}, Ljava/lang/Math;->abs(D)D

    move-result-wide v4

    const-wide v6, 0x3f50624dd2f1a9fcL    # 0.001

    cmpl-double p0, v4, v6

    if-lez p0, :cond_1

    .line 495
    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    .line 496
    const-string v1, "0.45"

    invoke-interface {p0, v3, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 497
    invoke-static {p1, p0}, Lru/stalker/anomaly/GameSettings;->write(Ljava/io/File;Ljava/util/Map;)V
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    .line 501
    :catch_0
    :cond_1
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const/4 p1, 0x1

    invoke-interface {p0, v2, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method static migrateStaticLight(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)Z
    .locals 5

    .line 522
    invoke-static {p0}, Lru/stalker/anomaly/GameSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 523
    const-string v1, "r1_mig"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_0

    return v2

    .line 524
    :cond_0
    invoke-static {p1}, Lru/stalker/anomaly/GameSettings;->userLtx(Ljava/io/File;)Ljava/io/File;

    move-result-object v3

    if-eqz v3, :cond_4

    .line 525
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_4

    if-eqz p2, :cond_4

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_0

    .line 526
    :cond_1
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v4, 0x1

    invoke-interface {v0, v1, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 527
    invoke-static {p2}, Lru/stalker/anomaly/GameSettings;->strongGpu(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_4

    invoke-static {p0}, Lru/stalker/anomaly/GameSettings;->pending(Landroid/content/Context;)Ljava/util/Map;

    move-result-object p2

    const-string v0, "renderer"

    invoke-interface {p2, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    goto :goto_0

    .line 528
    :cond_2
    invoke-static {v3}, Lru/stalker/anomaly/GameSettings;->read(Ljava/io/File;)Ljava/util/Map;

    move-result-object p2

    invoke-interface {p2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    if-eqz p2, :cond_4

    .line 529
    const-string v1, "renderer_r"

    invoke-virtual {p2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    const-string v1, "renderer_r1"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    goto :goto_0

    .line 530
    :cond_3
    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    .line 531
    invoke-interface {p2, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 532
    invoke-static {p0, p1, p2}, Lru/stalker/anomaly/GameSettings;->set(Landroid/content/Context;Ljava/io/File;Ljava/util/Map;)V

    return v4

    :cond_4
    :goto_0
    return v2
.end method

.method static migrateSunShadows(Landroid/content/Context;Ljava/io/File;)V
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 505
    invoke-static {p0}, Lru/stalker/anomaly/GameSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const/4 v0, 0x0

    .line 506
    const-string v1, "sun_shadow_mig"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 507
    :cond_0
    invoke-static {p1}, Lru/stalker/anomaly/GameSettings;->read(Ljava/io/File;)Ljava/util/Map;

    move-result-object v0

    const-string v2, "r2_sun"

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const-string v3, "off"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 508
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 509
    const-string v4, "on"

    invoke-interface {v0, v2, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 510
    const-string v2, "r2_sun_shadows"

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 511
    invoke-static {p1, v0}, Lru/stalker/anomaly/GameSettings;->write(Ljava/io/File;Ljava/util/Map;)V

    .line 513
    :cond_1
    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const/4 p1, 0x1

    invoke-interface {p0, v1, p1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method static nearestPreset(Ljava/util/Map;)I
    .locals 9
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)I"
        }
    .end annotation

    const/4 v0, 0x3

    const v1, 0x7fffffff

    const/4 v2, 0x0

    move v3, v2

    .line 369
    :goto_0
    sget-object v4, Lru/stalker/anomaly/GameSettings;->PRESET_VALUES:[[Ljava/lang/String;

    array-length v4, v4

    if-ge v3, v4, :cond_3

    move v4, v2

    move v5, v4

    .line 371
    :goto_1
    sget-object v6, Lru/stalker/anomaly/GameSettings;->PRESET_KEYS:[Ljava/lang/String;

    array-length v7, v6

    if-ge v4, v7, :cond_1

    .line 372
    aget-object v6, v6, v4

    invoke-interface {p0, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    sget-object v8, Lru/stalker/anomaly/GameSettings;->PRESET_VALUES:[[Ljava/lang/String;

    aget-object v8, v8, v3

    aget-object v8, v8, v4

    invoke-static {v6, v7, v8}, Lru/stalker/anomaly/GameSettings;->same(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_0

    add-int/lit8 v5, v5, 0x1

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    :cond_1
    if-ge v5, v1, :cond_2

    move v0, v3

    move v1, v5

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_3
    return v0
.end method

.method static opt(Ljava/lang/String;)Lru/stalker/anomaly/GameSettings$Opt;
    .locals 1

    .line 261
    sget-object v0, Lru/stalker/anomaly/GameSettings;->BY_KEY:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lru/stalker/anomaly/GameSettings$Opt;

    return-object p0
.end method

.method static parse(Ljava/lang/String;F)F
    .locals 0

    if-nez p0, :cond_0

    goto :goto_0

    .line 721
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    :goto_0
    return p1
.end method

.method static pending(Landroid/content/Context;)Ljava/util/Map;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 613
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 614
    invoke-static {p0}, Lru/stalker/anomaly/GameSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "gset_pending"

    const/4 v2, 0x0

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_0

    goto :goto_1

    .line 617
    :cond_0
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 618
    invoke-virtual {v1}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 619
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 620
    invoke-virtual {v1, v2}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    :cond_1
    :goto_1
    return-object v0
.end method

.method private static prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;
    .locals 2

    .line 627
    const-string v0, "launcher_anomaly"

    const/4 v1, 0x4

    invoke-virtual {p0, v0, v1}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p0

    return-object p0
.end method

.method static preset(I)Ljava/util/Map;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 337
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    const/4 v1, 0x0

    .line 338
    :goto_0
    sget-object v2, Lru/stalker/anomaly/GameSettings;->PRESET_KEYS:[Ljava/lang/String;

    array-length v3, v2

    if-ge v1, v3, :cond_0

    aget-object v2, v2, v1

    sget-object v3, Lru/stalker/anomaly/GameSettings;->PRESET_VALUES:[[Ljava/lang/String;

    aget-object v3, v3, p0

    aget-object v3, v3, v1

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    :cond_0
    return-object v0
.end method

.method static read(Ljava/io/File;)Ljava/util/Map;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            ")",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 632
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 633
    invoke-static {p0}, Lru/stalker/anomaly/GameFiles;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_0

    goto :goto_2

    .line 635
    :cond_0
    const-string v1, "\n"

    invoke-virtual {p0, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    array-length v1, p0

    const/4 v2, 0x0

    move v3, v2

    :goto_0
    if-ge v3, v1, :cond_4

    aget-object v4, p0, v3

    .line 636
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 637
    invoke-virtual {v4}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_3

    const-string v5, ";"

    invoke-virtual {v4, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_1

    goto :goto_1

    :cond_1
    const/16 v5, 0x20

    .line 638
    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    if-gtz v5, :cond_2

    goto :goto_1

    .line 640
    :cond_2
    invoke-virtual {v4, v2, v5}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v6

    add-int/lit8 v5, v5, 0x1

    invoke-virtual {v4, v5}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v0, v6, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_3
    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_4
    :goto_2
    return-object v0
.end method

.method static same(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z
    .locals 2

    const/4 p0, 0x1

    if-eqz p1, :cond_2

    if-nez p2, :cond_0

    goto :goto_0

    .line 731
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    return p0

    .line 732
    :cond_1
    invoke-static {p1, p2}, Lru/stalker/anomaly/GameSettings;->sameNumber(Ljava/lang/String;Ljava/lang/String;)Z

    move-result p0

    return p0

    :cond_2
    :goto_0
    if-ne p1, p2, :cond_3

    return p0

    :cond_3
    const/4 p0, 0x0

    return p0
.end method

.method static sameNumber(Ljava/lang/String;Ljava/lang/String;)Z
    .locals 1

    const/4 v0, 0x0

    if-eqz p0, :cond_1

    if-nez p1, :cond_0

    goto :goto_0

    .line 726
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p0

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Ljava/lang/Float;->parseFloat(Ljava/lang/String;)F

    move-result p1

    sub-float/2addr p0, p1

    invoke-static {p0}, Ljava/lang/Math;->abs(F)F

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    const p1, 0x3b83126f    # 0.004f

    cmpg-float p0, p0, p1

    if-gez p0, :cond_1

    const/4 p0, 0x1

    return p0

    :catch_0
    :cond_1
    :goto_0
    return v0
.end method

.method static section(I)Ljava/util/List;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(I)",
            "Ljava/util/List<",
            "Lru/stalker/anomaly/GameSettings$Opt;",
            ">;"
        }
    .end annotation

    .line 264
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 265
    sget-object v1, Lru/stalker/anomaly/GameSettings;->ALL:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/anomaly/GameSettings$Opt;

    iget v3, v2, Lru/stalker/anomaly/GameSettings$Opt;->section:I

    if-ne v3, p0, :cond_0

    invoke-interface {v0, v2}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method static set(Landroid/content/Context;Ljava/io/File;Ljava/util/Map;)V
    .locals 2
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Ljava/io/File;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .line 428
    invoke-interface {p2}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 429
    :cond_0
    invoke-static {p0}, Lru/stalker/anomaly/GameSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 430
    invoke-static {p0}, Lru/stalker/anomaly/GameSettings;->pending(Landroid/content/Context;)Ljava/util/Map;

    move-result-object p0

    .line 431
    invoke-interface {p0, p2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 432
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/util/Map;)V

    invoke-virtual {v1}, Lorg/json/JSONObject;->toString()Ljava/lang/String;

    move-result-object p0

    const-string v1, "gset_pending"

    invoke-interface {v0, v1, p0}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 433
    invoke-static {p1}, Lru/stalker/anomaly/GameSettings;->userLtx(Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 435
    :try_start_0
    invoke-static {p0, p2}, Lru/stalker/anomaly/GameSettings;->write(Ljava/io/File;Ljava/util/Map;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    :goto_0
    return-void
.end method

.method static strongGpu(Ljava/lang/String;)Z
    .locals 6

    .line 588
    const-string v0, "\\|"

    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    const/4 v0, 0x0

    aget-object p0, p0, v0

    const-string v1, "(TM)"

    const-string v2, ""

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replace(Ljava/lang/CharSequence;Ljava/lang/CharSequence;)Ljava/lang/String;

    move-result-object p0

    const-string v1, "\\s+"

    const-string v2, " "

    invoke-virtual {p0, v1, v2}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 589
    const-string v1, "Adreno (\\d+)"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 590
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    const/16 v3, 0x2d5

    const/16 v4, 0x2d0

    const/4 v5, 0x1

    if-eqz v2, :cond_3

    .line 591
    invoke-virtual {v1, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    const/16 v1, 0x33d

    if-ge p0, v1, :cond_2

    const/16 v1, 0x2e4

    if-lt p0, v1, :cond_0

    const/16 v1, 0x320

    if-lt p0, v1, :cond_2

    :cond_0
    const/16 v1, 0x294

    if-eq p0, v1, :cond_2

    if-eq p0, v4, :cond_2

    if-ne p0, v3, :cond_1

    goto :goto_0

    :cond_1
    return v0

    :cond_2
    :goto_0
    return v5

    .line 594
    :cond_3
    const-string v1, "Immortalis"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_4

    return v5

    .line 595
    :cond_4
    const-string v1, "Mali-G(\\d+)"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 596
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_7

    .line 597
    invoke-virtual {v1, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    if-eq p0, v5, :cond_6

    if-eq p0, v4, :cond_6

    if-eq p0, v3, :cond_6

    const/16 v1, 0x384

    if-lt p0, v1, :cond_5

    goto :goto_1

    :cond_5
    return v0

    :cond_6
    :goto_1
    return v5

    .line 600
    :cond_7
    const-string v1, "Xclipse (\\d+)"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 601
    invoke-virtual {p0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_8

    invoke-virtual {p0, v5}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0

    const/16 v1, 0x3ac

    if-lt p0, v1, :cond_8

    return v5

    :cond_8
    return v0
.end method

.method static undoForcedFx(Landroid/content/Context;Ljava/io/File;)Z
    .locals 13

    .line 543
    invoke-static {p0}, Lru/stalker/anomaly/GameSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 544
    const-string v1, "fx_unforce_0360"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_0

    return v2

    .line 545
    :cond_0
    invoke-static {p1}, Lru/stalker/anomaly/GameSettings;->userLtx(Ljava/io/File;)Ljava/io/File;

    move-result-object v3

    if-eqz v3, :cond_b

    .line 546
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_1

    goto/16 :goto_4

    .line 547
    :cond_1
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v4, 0x1

    invoke-interface {v0, v1, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 548
    invoke-static {v3}, Lru/stalker/anomaly/GameSettings;->read(Ljava/io/File;)Ljava/util/Map;

    move-result-object v0

    .line 549
    const-string v1, "renderer"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_b

    .line 550
    const-string v5, "renderer_r1"

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    goto/16 :goto_4

    .line 551
    :cond_2
    new-instance v3, Ljava/util/HashSet;

    const-string v10, "r3_dynamic_wet_surfaces"

    const-string v11, "r2_steep_parallax"

    const-string v5, "r2_sun_shafts"

    const-string v6, "r2_ssao"

    const-string v7, "r2_volumetric_lights"

    const-string v8, "r2_soft_particles"

    const-string v9, "r2_soft_water"

    filled-new-array/range {v5 .. v11}, [Ljava/lang/String;

    move-result-object v5

    invoke-static {v5}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v5

    invoke-direct {v3, v5}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    const/4 v5, 0x3

    const v6, 0x7fffffff

    move v7, v2

    .line 554
    :goto_0
    sget-object v8, Lru/stalker/anomaly/GameSettings;->PRESET_VALUES:[[Ljava/lang/String;

    array-length v8, v8

    if-ge v7, v8, :cond_6

    move v8, v2

    move v9, v8

    .line 556
    :goto_1
    sget-object v10, Lru/stalker/anomaly/GameSettings;->PRESET_KEYS:[Ljava/lang/String;

    array-length v11, v10

    if-ge v8, v11, :cond_4

    .line 557
    aget-object v11, v10, v8

    invoke-interface {v3, v11}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_3

    aget-object v11, v10, v8

    invoke-virtual {v1, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_3

    aget-object v10, v10, v8

    .line 558
    invoke-interface {v0, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    sget-object v12, Lru/stalker/anomaly/GameSettings;->PRESET_VALUES:[[Ljava/lang/String;

    aget-object v12, v12, v7

    aget-object v12, v12, v8

    invoke-static {v10, v11, v12}, Lru/stalker/anomaly/GameSettings;->same(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_3

    add-int/lit8 v9, v9, 0x1

    :cond_3
    add-int/lit8 v8, v8, 0x1

    goto :goto_1

    :cond_4
    if-ge v9, v6, :cond_5

    move v5, v7

    move v6, v9

    :cond_5
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 563
    :cond_6
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 564
    :goto_2
    sget-object v6, Lru/stalker/anomaly/GameSettings;->PRESET_KEYS:[Ljava/lang/String;

    array-length v7, v6

    if-ge v2, v7, :cond_9

    .line 565
    aget-object v7, v6, v2

    invoke-interface {v3, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_7

    goto :goto_3

    .line 566
    :cond_7
    sget-object v7, Lru/stalker/anomaly/GameSettings;->PRESET_VALUES:[[Ljava/lang/String;

    aget-object v8, v7, v5

    aget-object v8, v8, v2

    invoke-static {v8}, Lru/stalker/anomaly/GameSettings;->fxRank(Ljava/lang/String;)I

    move-result v8

    aget-object v9, v6, v2

    invoke-interface {v0, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-static {v9}, Lru/stalker/anomaly/GameSettings;->fxRank(Ljava/lang/String;)I

    move-result v9

    if-ltz v8, :cond_8

    if-ltz v9, :cond_8

    if-ge v8, v9, :cond_8

    .line 567
    aget-object v6, v6, v2

    aget-object v7, v7, v5

    aget-object v7, v7, v2

    invoke-interface {v1, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_8
    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 569
    :cond_9
    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_a

    invoke-static {p0, p1, v1}, Lru/stalker/anomaly/GameSettings;->set(Landroid/content/Context;Ljava/io/File;Ljava/util/Map;)V

    :cond_a
    return v4

    :cond_b
    :goto_4
    return v2
.end method

.method static userLtx(Ljava/io/File;)Ljava/io/File;
    .locals 3

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 407
    :cond_0
    new-instance v0, Ljava/io/File;

    new-instance v1, Ljava/io/File;

    invoke-static {p0}, Lru/stalker/anomaly/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    const-string v2, "appdata"

    invoke-direct {v1, p0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string p0, "user.ltx"

    invoke-direct {v0, v1, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private static withTwins(Ljava/util/Map;)Ljava/util/Map;
    .locals 7
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation

    .line 653
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0, p0}, Ljava/util/LinkedHashMap;-><init>(Ljava/util/Map;)V

    .line 654
    sget-object v1, Lru/stalker/anomaly/GameSettings;->TWINS:[[Ljava/lang/String;

    array-length v2, v1

    const/4 v3, 0x0

    move v4, v3

    :goto_0
    if-ge v4, v2, :cond_1

    aget-object v5, v1, v4

    aget-object v6, v5, v3

    invoke-interface {p0, v6}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_0

    const/4 v6, 0x1

    aget-object v6, v5, v6

    aget-object v5, v5, v3

    invoke-interface {p0, v5}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    invoke-interface {v0, v6, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_0
    add-int/lit8 v4, v4, 0x1

    goto :goto_0

    :cond_1
    return-object v0
.end method

.method static write(Ljava/io/File;Ljava/util/Map;)V
    .locals 11
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/io/File;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 681
    invoke-static {p1}, Lru/stalker/anomaly/GameSettings;->withTwins(Ljava/util/Map;)Ljava/util/Map;

    move-result-object p1

    .line 682
    invoke-static {p0}, Lru/stalker/anomaly/GameFiles;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    .line 683
    const-string v0, "rs_fullscreen on\r\nrs_always_active on\r\nmouse_sens 0.12\r\n"

    .line 684
    :cond_0
    const-string v1, "\r\n"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    const-string v3, "\n"

    if-eqz v2, :cond_1

    goto :goto_0

    :cond_1
    move-object v1, v3

    .line 685
    :goto_0
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 686
    invoke-virtual {v0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v3, v0

    const/4 v4, 0x0

    move v5, v4

    :goto_1
    const/4 v6, 0x1

    if-ge v5, v3, :cond_4

    aget-object v7, v0, v5

    .line 687
    const-string v8, "\r"

    invoke-virtual {v7, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_2

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    sub-int/2addr v8, v6

    invoke-virtual {v7, v4, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    .line 688
    :cond_2
    invoke-virtual {v7}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v6

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v6

    if-nez v6, :cond_3

    invoke-interface {v2, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    add-int/lit8 v5, v5, 0x1

    goto :goto_1

    .line 690
    :cond_4
    invoke-interface {p1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_5
    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/util/Map$Entry;

    .line 691
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    invoke-direct {v5}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " "

    invoke-virtual {v5, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    .line 692
    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    invoke-interface {v0}, Ljava/util/Map$Entry;->getValue()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    move v7, v4

    move v8, v7

    .line 694
    :goto_3
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v9

    if-ge v7, v9, :cond_8

    .line 695
    invoke-interface {v2, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    .line 696
    invoke-virtual {v9, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v10

    if-nez v10, :cond_6

    invoke-interface {v0}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v10

    invoke-virtual {v9, v10}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_7

    :cond_6
    invoke-interface {v2, v7, v3}, Ljava/util/List;->set(ILjava/lang/Object;)Ljava/lang/Object;

    move v8, v6

    :cond_7
    add-int/lit8 v7, v7, 0x1

    goto :goto_3

    :cond_8
    if-nez v8, :cond_5

    .line 698
    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 700
    :cond_9
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 701
    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {p1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_4

    .line 702
    :cond_a
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_c

    .line 703
    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_c

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v1

    if-eqz v1, :cond_b

    goto :goto_5

    :cond_b
    new-instance p0, Ljava/io/IOException;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u043d\u0435\u0442 \u043f\u0430\u043f\u043a\u0438 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {p0, p1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p0

    .line 704
    :cond_c
    :goto_5
    new-instance v1, Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, ".tmp"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v1, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 705
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 706
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v2, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/io/OutputStream;->write([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 707
    :try_start_1
    move-object v2, v0

    check-cast v2, Ljava/io/FileOutputStream;

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/FileDescriptor;->sync()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 708
    :catch_0
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    .line 709
    invoke-virtual {v1, p0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_d

    .line 711
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lru/stalker/anomaly/GameFiles;->writeText(Ljava/io/File;Ljava/lang/String;)V

    .line 713
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    :cond_d
    return-void

    :catchall_0
    move-exception p0

    .line 705
    :try_start_2
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_1

    goto :goto_6

    :catchall_1
    move-exception p1

    invoke-virtual {p0, p1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_6
    throw p0
.end method
