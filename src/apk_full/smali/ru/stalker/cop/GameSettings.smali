.class final Lru/stalker/cop/GameSettings;
.super Ljava/lang/Object;
.source "GameSettings.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/cop/GameSettings$Opt;,
        Lru/stalker/cop/GameSettings$Kind;
    }
.end annotation


# static fields
.field static final ALL:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lru/stalker/cop/GameSettings$Opt;",
            ">;"
        }
    .end annotation
.end field

.field private static final BY_KEY:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lru/stalker/cop/GameSettings$Opt;",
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


# direct methods
.method static constructor <clinit>()V
    .locals 29

    .line 111
    const-string v0, "off"

    const-string v1, "on"

    filled-new-array {v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/cop/GameSettings;->OFF_ON:[Ljava/lang/String;

    .line 112
    const-string v1, "\u0412\u043a\u043b"

    const-string v2, "\u0412\u044b\u043a\u043b"

    filled-new-array {v2, v1}, [Ljava/lang/String;

    move-result-object v1

    sput-object v1, Lru/stalker/cop/GameSettings;->OFF_ON_NAMES:[Ljava/lang/String;

    .line 115
    new-instance v3, Ljava/util/ArrayList;

    invoke-direct {v3}, Ljava/util/ArrayList;-><init>()V

    sput-object v3, Lru/stalker/cop/GameSettings;->ALL:Ljava/util/List;

    .line 116
    new-instance v3, Ljava/util/HashMap;

    invoke-direct {v3}, Ljava/util/HashMap;-><init>()V

    sput-object v3, Lru/stalker/cop/GameSettings;->BY_KEY:Ljava/util/Map;

    .line 122
    new-instance v4, Lru/stalker/cop/GameSettings$Opt;

    sget-object v7, Lru/stalker/cop/GameSettings$Kind;->SLIDER:Lru/stalker/cop/GameSettings$Kind;

    const-string v10, "\u0414\u0430\u043b\u044c\u043d\u043e\u0441\u0442\u044c \u0432\u0438\u0434\u0438\u043c\u043e\u0441\u0442\u0438"

    const-string v11, "\u041a\u0430\u043a \u0434\u0430\u043b\u0435\u043a\u043e \u043f\u0440\u043e\u0440\u0438\u0441\u043e\u0432\u0430\u043d \u043c\u0438\u0440. \u0414\u0430\u043b\u044c\u0448\u0435 \u2014 \u0431\u043e\u043b\u044c\u0448\u0435 \u043e\u0431\u044a\u0435\u043a\u0442\u043e\u0432 \u0432 \u043a\u0430\u0434\u0440\u0435"

    const-string v5, "rs_vis_distance"

    const/4 v6, 0x0

    const-string v8, "1."

    const/4 v9, 0x2

    invoke-direct/range {v4 .. v11}, Lru/stalker/cop/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/cop/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static {v4}, Lru/stalker/cop/GameSettings;->add(Lru/stalker/cop/GameSettings$Opt;)Lru/stalker/cop/GameSettings$Opt;

    move-result-object v3

    const v4, 0x3ecccccd    # 0.4f

    const/high16 v5, 0x3fc00000    # 1.5f

    .line 123
    invoke-virtual {v3, v4, v5}, Lru/stalker/cop/GameSettings$Opt;->range(FF)Lru/stalker/cop/GameSettings$Opt;

    .line 124
    new-instance v6, Lru/stalker/cop/GameSettings$Opt;

    sget-object v9, Lru/stalker/cop/GameSettings$Kind;->SLIDER:Lru/stalker/cop/GameSettings$Kind;

    const-string v12, "\u0414\u0435\u0442\u0430\u043b\u0438\u0437\u0430\u0446\u0438\u044f \u043e\u0431\u044a\u0435\u043a\u0442\u043e\u0432"

    const-string v13, "\u0421 \u043a\u0430\u043a\u043e\u0433\u043e \u0440\u0430\u0441\u0441\u0442\u043e\u044f\u043d\u0438\u044f \u043c\u043e\u0434\u0435\u043b\u0438 \u0441\u0442\u0430\u043d\u043e\u0432\u044f\u0442\u0441\u044f \u0443\u043f\u0440\u043e\u0449\u0451\u043d\u043d\u044b\u043c\u0438"

    const-string v7, "r__geometry_lod"

    const/4 v8, 0x0

    const-string v10, "0.75"

    const/4 v11, 0x2

    invoke-direct/range {v6 .. v13}, Lru/stalker/cop/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/cop/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static {v6}, Lru/stalker/cop/GameSettings;->add(Lru/stalker/cop/GameSettings$Opt;)Lru/stalker/cop/GameSettings$Opt;

    move-result-object v3

    const v4, 0x3dcccccd    # 0.1f

    .line 125
    invoke-virtual {v3, v4, v5}, Lru/stalker/cop/GameSettings$Opt;->range(FF)Lru/stalker/cop/GameSettings$Opt;

    .line 126
    new-instance v6, Lru/stalker/cop/GameSettings$Opt;

    sget-object v9, Lru/stalker/cop/GameSettings$Kind;->SLIDER:Lru/stalker/cop/GameSettings$Kind;

    const-string v12, "\u041f\u043b\u043e\u0442\u043d\u043e\u0441\u0442\u044c \u0442\u0440\u0430\u0432\u044b"

    const-string v13, "\u0413\u0443\u0449\u0435 \u0442\u0440\u0430\u0432\u0430 \u2014 \u0431\u043e\u043b\u044c\u0448\u0435 \u043d\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u0432 \u043f\u043e\u043b\u044f\u0445 \u0438 \u043d\u0430 \u0431\u043e\u043b\u043e\u0442\u0430\u0445"

    const-string v7, "r__detail_density"

    const-string v10, "0.6"

    invoke-direct/range {v6 .. v13}, Lru/stalker/cop/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/cop/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static {v6}, Lru/stalker/cop/GameSettings;->add(Lru/stalker/cop/GameSettings$Opt;)Lru/stalker/cop/GameSettings$Opt;

    move-result-object v3

    const v5, 0x3f7d70a4    # 0.99f

    .line 127
    invoke-virtual {v3, v4, v5}, Lru/stalker/cop/GameSettings$Opt;->range(FF)Lru/stalker/cop/GameSettings$Opt;

    move-result-object v3

    invoke-virtual {v3}, Lru/stalker/cop/GameSettings$Opt;->inverted()Lru/stalker/cop/GameSettings$Opt;

    .line 128
    new-instance v4, Lru/stalker/cop/GameSettings$Opt;

    sget-object v7, Lru/stalker/cop/GameSettings$Kind;->CHOICE:Lru/stalker/cop/GameSettings$Kind;

    const-string v10, "\u0414\u0430\u043b\u044c\u043d\u043e\u0441\u0442\u044c \u0442\u0440\u0430\u0432\u044b"

    const-string v11, "\u0414\u043e \u043a\u0430\u043a\u043e\u0433\u043e \u0440\u0430\u0441\u0441\u0442\u043e\u044f\u043d\u0438\u044f \u043f\u0440\u043e\u0440\u0438\u0441\u043e\u0432\u0430\u043d\u0430 \u0442\u0440\u0430\u0432\u0430"

    const-string v5, "r__detail_radius"

    const/4 v6, 0x0

    const-string v8, "49"

    const/4 v9, 0x2

    invoke-direct/range {v4 .. v11}, Lru/stalker/cop/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/cop/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static {v4}, Lru/stalker/cop/GameSettings;->add(Lru/stalker/cop/GameSettings$Opt;)Lru/stalker/cop/GameSettings$Opt;

    move-result-object v3

    const-string v4, "100"

    const-string v5, "150"

    const-string v6, "49"

    const-string v7, "75"

    filled-new-array {v6, v7, v4, v5}, [Ljava/lang/String;

    move-result-object v4

    const-string v5, "\u0414\u0430\u043b\u0435\u043a\u043e"

    const-string v6, "\u041e\u0447\u0435\u043d\u044c \u0434\u0430\u043b\u0435\u043a\u043e"

    const-string v7, "\u0411\u043b\u0438\u0437\u043a\u043e"

    const-string v8, "\u0421\u0440\u0435\u0434\u043d\u0435"

    filled-new-array {v7, v8, v5, v6}, [Ljava/lang/String;

    move-result-object v5

    .line 130
    invoke-virtual {v3, v4, v5}, Lru/stalker/cop/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/cop/GameSettings$Opt;

    .line 131
    new-instance v6, Lru/stalker/cop/GameSettings$Opt;

    sget-object v9, Lru/stalker/cop/GameSettings$Kind;->CHOICE:Lru/stalker/cop/GameSettings$Kind;

    const-string v12, "\u041a\u0430\u0447\u0435\u0441\u0442\u0432\u043e \u0442\u0435\u043a\u0441\u0442\u0443\u0440"

    const-string v13, "\u0427\u0451\u0442\u043a\u043e\u0441\u0442\u044c \u043f\u043e\u0432\u0435\u0440\u0445\u043d\u043e\u0441\u0442\u0435\u0439. \u0412\u044b\u0448\u0435 \u2014 \u0431\u043e\u043b\u044c\u0448\u0435 \u043f\u0430\u043c\u044f\u0442\u0438 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430"

    const-string v7, "texture_lod"

    const/4 v8, 0x0

    const-string v10, "1"

    const/4 v11, 0x1

    invoke-direct/range {v6 .. v13}, Lru/stalker/cop/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/cop/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static {v6}, Lru/stalker/cop/GameSettings;->add(Lru/stalker/cop/GameSettings$Opt;)Lru/stalker/cop/GameSettings$Opt;

    move-result-object v3

    const-string v4, "4"

    const-string v5, "3"

    const-string v6, "2"

    const-string v7, "1"

    const-string v8, "0"

    filled-new-array {v4, v5, v6, v7, v8}, [Ljava/lang/String;

    move-result-object v5

    const-string v9, "\u041c\u0430\u043a\u0441\u0438\u043c."

    const-string v10, "\u041c\u0438\u043d\u0438\u043c."

    const-string v11, "\u041d\u0438\u0437\u043a\u043e\u0435"

    const-string v12, "\u0421\u0440\u0435\u0434\u043d\u0435\u0435"

    const-string v13, "\u0412\u044b\u0441\u043e\u043a\u043e\u0435"

    filled-new-array {v10, v11, v12, v13, v9}, [Ljava/lang/String;

    move-result-object v9

    .line 133
    invoke-virtual {v3, v5, v9}, Lru/stalker/cop/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/cop/GameSettings$Opt;

    .line 134
    new-instance v14, Lru/stalker/cop/GameSettings$Opt;

    sget-object v17, Lru/stalker/cop/GameSettings$Kind;->CHOICE:Lru/stalker/cop/GameSettings$Kind;

    const-string v20, "\u0424\u0438\u043b\u044c\u0442\u0440\u0430\u0446\u0438\u044f \u0442\u0435\u043a\u0441\u0442\u0443\u0440"

    const-string v21, "\u0427\u0451\u0442\u043a\u043e\u0441\u0442\u044c \u0434\u043e\u0440\u043e\u0433\u0438 \u0438 \u0437\u0435\u043c\u043b\u0438 \u043f\u043e\u0434 \u0443\u0433\u043b\u043e\u043c, \u0432\u0434\u0430\u043b\u0438"

    const-string v15, "r__tf_aniso"

    const/16 v16, 0x0

    const-string v18, "8"

    const/16 v19, 0x1

    invoke-direct/range {v14 .. v21}, Lru/stalker/cop/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/cop/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static {v14}, Lru/stalker/cop/GameSettings;->add(Lru/stalker/cop/GameSettings$Opt;)Lru/stalker/cop/GameSettings$Opt;

    move-result-object v3

    const-string v5, "8"

    const-string v9, "16"

    filled-new-array {v7, v6, v4, v5, v9}, [Ljava/lang/String;

    move-result-object v4

    const-string v5, "8\u00d7"

    const-string v6, "16\u00d7"

    const-string v9, "2\u00d7"

    const-string v10, "4\u00d7"

    filled-new-array {v2, v9, v10, v5, v6}, [Ljava/lang/String;

    move-result-object v5

    .line 136
    invoke-virtual {v3, v4, v5}, Lru/stalker/cop/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/cop/GameSettings$Opt;

    .line 139
    new-instance v14, Lru/stalker/cop/GameSettings$Opt;

    sget-object v17, Lru/stalker/cop/GameSettings$Kind;->CHOICE:Lru/stalker/cop/GameSettings$Kind;

    const-string v20, "\u041e\u0441\u0432\u0435\u0449\u0435\u043d\u0438\u0435"

    const-string v21, "\u0421\u0442\u0430\u0442\u0438\u0447\u0435\u0441\u043a\u043e\u0435 \u2014 \u0441\u0432\u0435\u0442 \u0438\u0437 \u043a\u0430\u0440\u0442 \u0443\u0440\u043e\u0432\u043d\u044f, \u043a\u0430\u043a \u043d\u0430 \u0441\u043b\u0430\u0431\u044b\u0445 \u043a\u043e\u043c\u043f\u044c\u044e\u0442\u0435\u0440\u0430\u0445: \u0437\u0430\u043c\u0435\u0442\u043d\u043e \u0431\u044b\u0441\u0442\u0440\u0435\u0435. \u0421\u043e\u043b\u043d\u0446\u0435, \u0442\u0435\u043d\u0438 \u0438 \u043e\u0441\u0442\u0430\u043b\u044c\u043d\u043e\u0439 \u0441\u0432\u0435\u0442 \u043d\u0438\u0436\u0435 \u2014 \u0442\u043e\u043b\u044c\u043a\u043e \u0432 \u0434\u0438\u043d\u0430\u043c\u0438\u0447\u0435\u0441\u043a\u043e\u043c"

    const-string v15, "renderer"

    const/16 v16, 0x1

    const-string v18, "renderer_r1"

    const/16 v19, 0x3

    invoke-direct/range {v14 .. v21}, Lru/stalker/cop/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/cop/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static {v14}, Lru/stalker/cop/GameSettings;->add(Lru/stalker/cop/GameSettings$Opt;)Lru/stalker/cop/GameSettings$Opt;

    move-result-object v3

    const-string v18, "renderer_r3"

    const-string v19, "renderer_r4"

    const-string v14, "renderer_r1"

    const-string v15, "renderer_r2a"

    const-string v16, "renderer_r2"

    const-string v17, "renderer_r2.5"

    filled-new-array/range {v14 .. v19}, [Ljava/lang/String;

    move-result-object v4

    const-string v18, "\u0414\u0438\u043d\u0430\u043c\u0438\u0447\u0435\u0441\u043a\u043e\u0435 (DX10)"

    const-string v19, "\u041c\u0430\u043a\u0441\u0438\u043c\u0430\u043b\u044c\u043d\u043e\u0435 (DX11)"

    const-string v14, "\u0421\u0442\u0430\u0442\u0438\u0447\u0435\u0441\u043a\u043e\u0435 (DX8)"

    const-string v15, "\u041e\u0431\u044a\u0435\u043a\u0442\u044b (DX9)"

    const-string v16, "\u041f\u043e\u043b\u043d\u043e\u0435 (DX9)"

    const-string v17, "\u0423\u043b\u0443\u0447\u0448\u0435\u043d\u043d\u043e\u0435 (DX9)"

    filled-new-array/range {v14 .. v19}, [Ljava/lang/String;

    move-result-object v5

    .line 142
    invoke-virtual {v3, v4, v5}, Lru/stalker/cop/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/cop/GameSettings$Opt;

    .line 144
    new-instance v14, Lru/stalker/cop/GameSettings$Opt;

    sget-object v17, Lru/stalker/cop/GameSettings$Kind;->TOGGLE:Lru/stalker/cop/GameSettings$Kind;

    const-string v20, "\u041e\u0441\u0432\u0435\u0449\u0435\u043d\u0438\u0435 \u0441\u043e\u043b\u043d\u0446\u0435\u043c"

    const-string v21, "\u041f\u0440\u044f\u043c\u043e\u0439 \u0441\u0432\u0435\u0442 \u0441\u043e\u043b\u043d\u0446\u0430. \u0411\u0435\u0437 \u043d\u0435\u0433\u043e \u0434\u043d\u0451\u043c \u0442\u0435\u043c\u043d\u043e \u0438 \u043f\u043b\u043e\u0441\u043a\u043e"

    const-string v15, "r2_sun"

    const/16 v16, 0x1

    const-string v18, "on"

    const/16 v19, 0x2

    invoke-direct/range {v14 .. v21}, Lru/stalker/cop/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/cop/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static {v14}, Lru/stalker/cop/GameSettings;->add(Lru/stalker/cop/GameSettings$Opt;)Lru/stalker/cop/GameSettings$Opt;

    move-result-object v3

    .line 145
    invoke-virtual {v3, v0, v1}, Lru/stalker/cop/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/cop/GameSettings$Opt;

    .line 146
    new-instance v14, Lru/stalker/cop/GameSettings$Opt;

    sget-object v17, Lru/stalker/cop/GameSettings$Kind;->TOGGLE:Lru/stalker/cop/GameSettings$Kind;

    const-string v20, "\u0422\u0435\u043d\u0438 \u043e\u0442 \u0441\u043e\u043b\u043d\u0446\u0430"

    const-string v21, "\u0421\u0430\u043c\u0430\u044f \u0442\u044f\u0436\u0451\u043b\u0430\u044f \u0447\u0430\u0441\u0442\u044c \u0441\u043e\u043b\u043d\u0446\u0430. \u0411\u0435\u0437 \u0442\u0435\u043d\u0435\u0439 \u0441\u0432\u0435\u0442 \u043e\u0441\u0442\u0430\u0451\u0442\u0441\u044f, \u0430 \u0438\u0433\u0440\u0430 \u0437\u0430\u043c\u0435\u0442\u043d\u043e \u0431\u044b\u0441\u0442\u0440\u0435\u0435"

    const-string v15, "r2_sun_shadows"

    const-string v18, "on"

    const/16 v19, 0x3

    invoke-direct/range {v14 .. v21}, Lru/stalker/cop/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/cop/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static {v14}, Lru/stalker/cop/GameSettings;->add(Lru/stalker/cop/GameSettings$Opt;)Lru/stalker/cop/GameSettings$Opt;

    move-result-object v3

    .line 147
    invoke-virtual {v3, v0, v1}, Lru/stalker/cop/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/cop/GameSettings$Opt;

    .line 148
    new-instance v14, Lru/stalker/cop/GameSettings$Opt;

    sget-object v17, Lru/stalker/cop/GameSettings$Kind;->TOGGLE:Lru/stalker/cop/GameSettings$Kind;

    const-string v20, "\u0410\u0432\u0442\u043e\u043e\u0442\u043a\u043b\u044e\u0447\u0435\u043d\u0438\u0435 \u0442\u0435\u043d\u0435\u0439"

    const-string v21, "\u0415\u0441\u043b\u0438 \u043a\u0430\u0434\u0440\u043e\u0432 \u0434\u043e\u043b\u0433\u043e \u043d\u0435 \u0445\u0432\u0430\u0442\u0430\u0435\u0442, \u0442\u0435\u043d\u0438 \u043e\u0442 \u0441\u043e\u043b\u043d\u0446\u0430 \u0432\u044b\u043a\u043b\u044e\u0447\u0430\u044e\u0442\u0441\u044f \u0434\u043e \u0441\u043b\u0435\u0434\u0443\u044e\u0449\u0435\u0433\u043e \u0443\u0440\u043e\u0432\u043d\u044f. \u0411\u0435\u0437 \u043d\u0438\u0445 \u0441\u043e\u043b\u043d\u0446\u0435 \u0441\u0432\u0435\u0442\u0438\u0442 \u0438 \u0432 \u0434\u043e\u043c\u0430\u0445"

    const-string v15, "rs_sun_shadows_auto"

    const-string v18, "0"

    const/16 v19, 0x0

    invoke-direct/range {v14 .. v21}, Lru/stalker/cop/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/cop/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static {v14}, Lru/stalker/cop/GameSettings;->add(Lru/stalker/cop/GameSettings$Opt;)Lru/stalker/cop/GameSettings$Opt;

    move-result-object v3

    filled-new-array {v8, v7}, [Ljava/lang/String;

    move-result-object v4

    .line 150
    invoke-virtual {v3, v4, v1}, Lru/stalker/cop/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/cop/GameSettings$Opt;

    .line 151
    new-instance v14, Lru/stalker/cop/GameSettings$Opt;

    sget-object v17, Lru/stalker/cop/GameSettings$Kind;->CHOICE:Lru/stalker/cop/GameSettings$Kind;

    const-string v20, "\u041a\u0430\u0447\u0435\u0441\u0442\u0432\u043e \u0441\u043e\u043b\u043d\u0435\u0447\u043d\u044b\u0445 \u0442\u0435\u043d\u0435\u0439"

    const-string v21, "\u0427\u0451\u0442\u043a\u043e\u0441\u0442\u044c \u0438 \u0434\u0430\u043b\u044c\u043d\u043e\u0441\u0442\u044c \u0442\u0435\u043d\u0435\u0439 \u043e\u0442 \u0441\u043e\u043b\u043d\u0446\u0430"

    const-string v15, "r2_sun_quality"

    const-string v18, "st_opt_medium"

    const/16 v19, 0x3

    invoke-direct/range {v14 .. v21}, Lru/stalker/cop/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/cop/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static {v14}, Lru/stalker/cop/GameSettings;->add(Lru/stalker/cop/GameSettings$Opt;)Lru/stalker/cop/GameSettings$Opt;

    move-result-object v3

    const-string v4, "st_opt_low"

    const-string v5, "st_opt_medium"

    const-string v6, "st_opt_high"

    filled-new-array {v4, v5, v6}, [Ljava/lang/String;

    move-result-object v9

    filled-new-array {v11, v12, v13}, [Ljava/lang/String;

    move-result-object v10

    .line 153
    invoke-virtual {v3, v9, v10}, Lru/stalker/cop/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/cop/GameSettings$Opt;

    .line 154
    new-instance v14, Lru/stalker/cop/GameSettings$Opt;

    sget-object v17, Lru/stalker/cop/GameSettings$Kind;->CHOICE:Lru/stalker/cop/GameSettings$Kind;

    const-string v20, "\u0420\u0430\u0437\u043c\u0435\u0440 \u043a\u0430\u0440\u0442\u044b \u0442\u0435\u043d\u0435\u0439"

    const-string v21, "\u0411\u043e\u043b\u044c\u0448\u0435 \u2014 \u0440\u0435\u0437\u0447\u0435 \u043a\u0440\u0430\u044f \u0442\u0435\u043d\u0435\u0439, \u043d\u043e \u0431\u043e\u043b\u044c\u0448\u0435 \u043f\u0430\u043c\u044f\u0442\u0438 \u0438 \u043d\u0430\u0433\u0440\u0443\u0437\u043a\u0438"

    const-string v15, "r2_smap_size"

    const-string v18, "2048"

    const/16 v19, 0x2

    invoke-direct/range {v14 .. v21}, Lru/stalker/cop/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/cop/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static {v14}, Lru/stalker/cop/GameSettings;->add(Lru/stalker/cop/GameSettings$Opt;)Lru/stalker/cop/GameSettings$Opt;

    move-result-object v3

    const-string v9, "3072"

    const-string v10, "4096"

    const-string v14, "1024"

    const-string v15, "1536"

    move-object/from16 v16, v7

    const-string v7, "2048"

    filled-new-array {v14, v15, v7, v9, v10}, [Ljava/lang/String;

    move-result-object v7

    const-string v9, "3072"

    const-string v10, "4096"

    move-object/from16 v17, v8

    const-string v8, "2048"

    filled-new-array {v14, v15, v8, v9, v10}, [Ljava/lang/String;

    move-result-object v8

    .line 156
    invoke-virtual {v3, v7, v8}, Lru/stalker/cop/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/cop/GameSettings$Opt;

    .line 157
    new-instance v18, Lru/stalker/cop/GameSettings$Opt;

    sget-object v21, Lru/stalker/cop/GameSettings$Kind;->TOGGLE:Lru/stalker/cop/GameSettings$Kind;

    const-string v24, "\u0422\u0435\u043d\u0438 \u043e\u0442 \u0442\u0440\u0430\u0432\u044b"

    const-string v25, "\u0422\u0440\u0430\u0432\u0430 \u0438 \u043a\u0443\u0441\u0442\u044b \u043e\u0442\u0431\u0440\u0430\u0441\u044b\u0432\u0430\u044e\u0442 \u0442\u0435\u043d\u044c \u043e\u0442 \u0441\u043e\u043b\u043d\u0446\u0430"

    const-string v19, "r2_sun_details"

    const/16 v20, 0x1

    const-string v22, "off"

    const/16 v23, 0x2

    invoke-direct/range {v18 .. v25}, Lru/stalker/cop/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/cop/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static/range {v18 .. v18}, Lru/stalker/cop/GameSettings;->add(Lru/stalker/cop/GameSettings$Opt;)Lru/stalker/cop/GameSettings$Opt;

    move-result-object v3

    .line 158
    invoke-virtual {v3, v0, v1}, Lru/stalker/cop/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/cop/GameSettings$Opt;

    .line 159
    new-instance v18, Lru/stalker/cop/GameSettings$Opt;

    sget-object v21, Lru/stalker/cop/GameSettings$Kind;->CHOICE:Lru/stalker/cop/GameSettings$Kind;

    const-string v24, "\u0417\u0430\u0442\u0435\u043d\u0435\u043d\u0438\u0435 \u0432 \u0443\u0433\u043b\u0430\u0445"

    const-string v25, "\u041c\u044f\u0433\u043a\u0430\u044f \u0442\u0435\u043d\u044c \u0432 \u0443\u0433\u043b\u0430\u0445 \u0438 \u0449\u0435\u043b\u044f\u0445 \u2014 \u043e\u0431\u044a\u0451\u043c \u043a\u0430\u0440\u0442\u0438\u043d\u043a\u0438"

    const-string v19, "r2_ssao"

    const-string v22, "st_opt_high"

    const/16 v23, 0x3

    invoke-direct/range {v18 .. v25}, Lru/stalker/cop/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/cop/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static/range {v18 .. v18}, Lru/stalker/cop/GameSettings;->add(Lru/stalker/cop/GameSettings$Opt;)Lru/stalker/cop/GameSettings$Opt;

    move-result-object v3

    const-string v7, "st_opt_off"

    filled-new-array {v7, v4, v5, v6}, [Ljava/lang/String;

    move-result-object v8

    filled-new-array {v2, v11, v12, v13}, [Ljava/lang/String;

    move-result-object v9

    .line 161
    invoke-virtual {v3, v8, v9}, Lru/stalker/cop/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/cop/GameSettings$Opt;

    .line 163
    new-instance v18, Lru/stalker/cop/GameSettings$Opt;

    sget-object v21, Lru/stalker/cop/GameSettings$Kind;->CHOICE:Lru/stalker/cop/GameSettings$Kind;

    const-string v24, "\u0421\u043e\u043b\u043d\u0435\u0447\u043d\u044b\u0435 \u043b\u0443\u0447\u0438"

    const-string v25, "\u041b\u0443\u0447\u0438 \u0441\u0432\u0435\u0442\u0430 \u0441\u043a\u0432\u043e\u0437\u044c \u043b\u0438\u0441\u0442\u0432\u0443 \u0438 \u043e\u043a\u043d\u0430"

    const-string v19, "r2_sun_shafts"

    const-string v22, "st_opt_medium"

    invoke-direct/range {v18 .. v25}, Lru/stalker/cop/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/cop/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static/range {v18 .. v18}, Lru/stalker/cop/GameSettings;->add(Lru/stalker/cop/GameSettings$Opt;)Lru/stalker/cop/GameSettings$Opt;

    move-result-object v3

    filled-new-array {v7, v4, v5, v6}, [Ljava/lang/String;

    move-result-object v8

    const-string v9, "\u0421\u0440\u0435\u0434\u043d\u0438\u0435"

    const-string v10, "\u0412\u044b\u0441\u043e\u043a\u0438\u0435"

    const-string v11, "\u041d\u0438\u0437\u043a\u0438\u0435"

    filled-new-array {v2, v11, v9, v10}, [Ljava/lang/String;

    move-result-object v9

    .line 165
    invoke-virtual {v3, v8, v9}, Lru/stalker/cop/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/cop/GameSettings$Opt;

    .line 167
    new-instance v18, Lru/stalker/cop/GameSettings$Opt;

    sget-object v21, Lru/stalker/cop/GameSettings$Kind;->TOGGLE:Lru/stalker/cop/GameSettings$Kind;

    const-string v24, "\u041e\u0431\u044a\u0451\u043c\u043d\u044b\u0439 \u0441\u0432\u0435\u0442"

    const-string v25, "\u0412\u0438\u0434\u0438\u043c\u044b\u0435 \u043a\u043e\u043d\u0443\u0441\u044b \u0441\u0432\u0435\u0442\u0430 \u043e\u0442 \u0444\u043e\u043d\u0430\u0440\u0435\u0439 \u0438 \u043b\u0430\u043c\u043f"

    const-string v19, "r2_volumetric_lights"

    const-string v22, "on"

    invoke-direct/range {v18 .. v25}, Lru/stalker/cop/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/cop/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static/range {v18 .. v18}, Lru/stalker/cop/GameSettings;->add(Lru/stalker/cop/GameSettings$Opt;)Lru/stalker/cop/GameSettings$Opt;

    move-result-object v3

    .line 168
    invoke-virtual {v3, v0, v1}, Lru/stalker/cop/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/cop/GameSettings$Opt;

    .line 169
    new-instance v8, Lru/stalker/cop/GameSettings$Opt;

    sget-object v11, Lru/stalker/cop/GameSettings$Kind;->SLIDER:Lru/stalker/cop/GameSettings$Kind;

    const-string v14, "\u0414\u0430\u043b\u044c\u043d\u043e\u0441\u0442\u044c \u043e\u0441\u0432\u0435\u0449\u0435\u043d\u0438\u044f"

    const-string v15, "\u0421 \u043a\u0430\u043a\u043e\u0433\u043e \u0440\u0430\u0441\u0441\u0442\u043e\u044f\u043d\u0438\u044f \u0432\u0438\u0434\u043d\u044b \u043b\u0430\u043c\u043f\u044b \u0438 \u043a\u043e\u0441\u0442\u0440\u044b"

    const-string v9, "r2_slight_fade"

    const/4 v10, 0x1

    const-string v12, "0.5"

    const/4 v13, 0x2

    invoke-direct/range {v8 .. v15}, Lru/stalker/cop/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/cop/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static {v8}, Lru/stalker/cop/GameSettings;->add(Lru/stalker/cop/GameSettings$Opt;)Lru/stalker/cop/GameSettings$Opt;

    move-result-object v3

    const v8, 0x3e4ccccd    # 0.2f

    const/high16 v9, 0x3f800000    # 1.0f

    .line 170
    invoke-virtual {v3, v8, v9}, Lru/stalker/cop/GameSettings$Opt;->range(FF)Lru/stalker/cop/GameSettings$Opt;

    .line 171
    new-instance v18, Lru/stalker/cop/GameSettings$Opt;

    sget-object v21, Lru/stalker/cop/GameSettings$Kind;->TOGGLE:Lru/stalker/cop/GameSettings$Kind;

    const-string v24, "\u0424\u043e\u043d\u0430\u0440\u0438 \u0443 \u0441\u0442\u0430\u043b\u043a\u0435\u0440\u043e\u0432"

    const-string v25, "\u0421\u0442\u0430\u043b\u043a\u0435\u0440\u044b \u043d\u043e\u0447\u044c\u044e \u0441\u0432\u0435\u0442\u044f\u0442 \u043d\u0430\u0441\u0442\u043e\u044f\u0449\u0438\u043c\u0438 \u0444\u043e\u043d\u0430\u0440\u044f\u043c\u0438"

    const-string v19, "ai_use_torch_dynamic_lights"

    const-string v22, "on"

    const/16 v23, 0x2

    invoke-direct/range {v18 .. v25}, Lru/stalker/cop/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/cop/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static/range {v18 .. v18}, Lru/stalker/cop/GameSettings;->add(Lru/stalker/cop/GameSettings$Opt;)Lru/stalker/cop/GameSettings$Opt;

    move-result-object v3

    .line 172
    invoke-virtual {v3, v0, v1}, Lru/stalker/cop/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/cop/GameSettings$Opt;

    .line 175
    new-instance v18, Lru/stalker/cop/GameSettings$Opt;

    sget-object v21, Lru/stalker/cop/GameSettings$Kind;->TOGGLE:Lru/stalker/cop/GameSettings$Kind;

    const-string v24, "\u0420\u0430\u0437\u043c\u044b\u0442\u0438\u0435 \u0432\u0434\u0430\u043b\u0438"

    const-string v25, "\u0414\u0430\u043b\u044c\u043d\u0438\u0439 \u043f\u043b\u0430\u043d \u043c\u044f\u0433\u043a\u043e \u0440\u0430\u0437\u043c\u044b\u0442, \u043a\u0430\u043a \u0432 \u043e\u0431\u044a\u0435\u043a\u0442\u0438\u0432\u0435"

    const-string v19, "r2_dof_enable"

    const/16 v20, 0x2

    const-string v22, "on"

    invoke-direct/range {v18 .. v25}, Lru/stalker/cop/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/cop/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static/range {v18 .. v18}, Lru/stalker/cop/GameSettings;->add(Lru/stalker/cop/GameSettings$Opt;)Lru/stalker/cop/GameSettings$Opt;

    move-result-object v3

    .line 176
    invoke-virtual {v3, v0, v1}, Lru/stalker/cop/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/cop/GameSettings$Opt;

    .line 177
    new-instance v18, Lru/stalker/cop/GameSettings$Opt;

    sget-object v21, Lru/stalker/cop/GameSettings$Kind;->CHOICE:Lru/stalker/cop/GameSettings$Kind;

    const-string v24, "\u041e\u0442\u0440\u0430\u0436\u0435\u043d\u0438\u044f \u0432 \u0432\u043e\u0434\u0435"

    const-string v25, "\u0427\u0442\u043e \u043e\u0442\u0440\u0430\u0436\u0430\u0435\u0442\u0441\u044f \u0432 \u043b\u0443\u0436\u0430\u0445 \u0438 \u043e\u0437\u0451\u0440\u0430\u0445"

    const-string v19, "r3_water_refl"

    const-string v22, "st_opt_high"

    invoke-direct/range {v18 .. v25}, Lru/stalker/cop/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/cop/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static/range {v18 .. v18}, Lru/stalker/cop/GameSettings;->add(Lru/stalker/cop/GameSettings$Opt;)Lru/stalker/cop/GameSettings$Opt;

    move-result-object v3

    const-string v8, "st_opt_ultra"

    filled-new-array {v7, v4, v5, v6, v8}, [Ljava/lang/String;

    move-result-object v4

    const-string v5, "\u0412\u044b\u0441\u043e\u043a\u0438\u0435"

    const-string v6, "\u0423\u043b\u044c\u0442\u0440\u0430"

    const-string v7, "\u041d\u0438\u0437\u043a\u0438\u0435"

    const-string v8, "\u0421\u0440\u0435\u0434\u043d\u0438\u0435"

    filled-new-array {v2, v7, v8, v5, v6}, [Ljava/lang/String;

    move-result-object v2

    .line 179
    invoke-virtual {v3, v4, v2}, Lru/stalker/cop/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/cop/GameSettings$Opt;

    .line 181
    new-instance v18, Lru/stalker/cop/GameSettings$Opt;

    sget-object v21, Lru/stalker/cop/GameSettings$Kind;->TOGGLE:Lru/stalker/cop/GameSettings$Kind;

    const-string v24, "\u041c\u043e\u043a\u0440\u044b\u0435 \u043f\u043e\u0432\u0435\u0440\u0445\u043d\u043e\u0441\u0442\u0438"

    const-string v25, "\u0412 \u0434\u043e\u0436\u0434\u044c \u0437\u0435\u043c\u043b\u044f \u0438 \u0441\u0442\u0435\u043d\u044b \u0431\u043b\u0435\u0441\u0442\u044f\u0442 \u043e\u0442 \u0432\u043e\u0434\u044b"

    const-string v19, "r3_dynamic_wet_surfaces"

    const-string v22, "on"

    invoke-direct/range {v18 .. v25}, Lru/stalker/cop/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/cop/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static/range {v18 .. v18}, Lru/stalker/cop/GameSettings;->add(Lru/stalker/cop/GameSettings$Opt;)Lru/stalker/cop/GameSettings$Opt;

    move-result-object v2

    .line 182
    invoke-virtual {v2, v0, v1}, Lru/stalker/cop/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/cop/GameSettings$Opt;

    .line 183
    new-instance v18, Lru/stalker/cop/GameSettings$Opt;

    sget-object v21, Lru/stalker/cop/GameSettings$Kind;->TOGGLE:Lru/stalker/cop/GameSettings$Kind;

    const-string v24, "\u0420\u0435\u043b\u044c\u0435\u0444 \u043f\u043e\u0432\u0435\u0440\u0445\u043d\u043e\u0441\u0442\u0435\u0439"

    const-string v25, "\u041a\u0438\u0440\u043f\u0438\u0447\u0438 \u0438 \u043a\u0430\u043c\u043d\u0438 \u0432\u044b\u0433\u043b\u044f\u0434\u044f\u0442 \u0432\u044b\u043f\u0443\u043a\u043b\u044b\u043c\u0438"

    const-string v19, "r2_steep_parallax"

    const-string v22, "on"

    invoke-direct/range {v18 .. v25}, Lru/stalker/cop/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/cop/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static/range {v18 .. v18}, Lru/stalker/cop/GameSettings;->add(Lru/stalker/cop/GameSettings$Opt;)Lru/stalker/cop/GameSettings$Opt;

    move-result-object v2

    .line 184
    invoke-virtual {v2, v0, v1}, Lru/stalker/cop/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/cop/GameSettings$Opt;

    .line 185
    new-instance v18, Lru/stalker/cop/GameSettings$Opt;

    sget-object v21, Lru/stalker/cop/GameSettings$Kind;->TOGGLE:Lru/stalker/cop/GameSettings$Kind;

    const-string v24, "\u041c\u044f\u0433\u043a\u0438\u0435 \u0447\u0430\u0441\u0442\u0438\u0446\u044b"

    const-string v25, "\u0414\u044b\u043c \u0438 \u043f\u044b\u043b\u044c \u0431\u0435\u0437 \u0440\u0435\u0437\u043a\u0438\u0445 \u043a\u0440\u0430\u0451\u0432 \u0443 \u0441\u0442\u0435\u043d \u0438 \u0437\u0435\u043c\u043b\u0438"

    const-string v19, "r2_soft_particles"

    const-string v22, "on"

    const/16 v23, 0x1

    invoke-direct/range {v18 .. v25}, Lru/stalker/cop/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/cop/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static/range {v18 .. v18}, Lru/stalker/cop/GameSettings;->add(Lru/stalker/cop/GameSettings$Opt;)Lru/stalker/cop/GameSettings$Opt;

    move-result-object v2

    .line 186
    invoke-virtual {v2, v0, v1}, Lru/stalker/cop/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/cop/GameSettings$Opt;

    .line 187
    new-instance v18, Lru/stalker/cop/GameSettings$Opt;

    sget-object v21, Lru/stalker/cop/GameSettings$Kind;->TOGGLE:Lru/stalker/cop/GameSettings$Kind;

    const-string v24, "\u041c\u044f\u0433\u043a\u0430\u044f \u0432\u043e\u0434\u0430"

    const-string v25, "\u041f\u043b\u0430\u0432\u043d\u044b\u0439 \u043a\u0440\u0430\u0439 \u0432\u043e\u0434\u044b \u0443 \u0431\u0435\u0440\u0435\u0433\u0430"

    const-string v19, "r2_soft_water"

    const-string v22, "on"

    invoke-direct/range {v18 .. v25}, Lru/stalker/cop/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/cop/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static/range {v18 .. v18}, Lru/stalker/cop/GameSettings;->add(Lru/stalker/cop/GameSettings$Opt;)Lru/stalker/cop/GameSettings$Opt;

    move-result-object v2

    .line 188
    invoke-virtual {v2, v0, v1}, Lru/stalker/cop/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/cop/GameSettings$Opt;

    .line 189
    new-instance v18, Lru/stalker/cop/GameSettings$Opt;

    sget-object v21, Lru/stalker/cop/GameSettings$Kind;->TOGGLE:Lru/stalker/cop/GameSettings$Kind;

    const-string v24, "\u0423\u043f\u0440\u043e\u0449\u0451\u043d\u043d\u043e\u0435 \u0441\u0432\u0435\u0447\u0435\u043d\u0438\u0435"

    const-string v25, "\u0412\u043a\u043b\u044e\u0447\u0435\u043d\u043e \u2014 \u0441\u0432\u0435\u0447\u0435\u043d\u0438\u0435 \u044f\u0440\u043a\u0438\u0445 \u043c\u0435\u0441\u0442 \u0434\u0435\u0448\u0435\u0432\u043b\u0435, \u043d\u043e \u0433\u0440\u0443\u0431\u0435\u0435"

    const-string v19, "r2_ls_bloom_fast"

    const-string v22, "off"

    invoke-direct/range {v18 .. v25}, Lru/stalker/cop/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/cop/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static/range {v18 .. v18}, Lru/stalker/cop/GameSettings;->add(Lru/stalker/cop/GameSettings$Opt;)Lru/stalker/cop/GameSettings$Opt;

    move-result-object v2

    .line 190
    invoke-virtual {v2, v0, v1}, Lru/stalker/cop/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/cop/GameSettings$Opt;

    move-result-object v2

    invoke-virtual {v2}, Lru/stalker/cop/GameSettings$Opt;->cheapOn()Lru/stalker/cop/GameSettings$Opt;

    .line 191
    new-instance v18, Lru/stalker/cop/GameSettings$Opt;

    sget-object v21, Lru/stalker/cop/GameSettings$Kind;->SLIDER:Lru/stalker/cop/GameSettings$Kind;

    const-string v24, "\u041a\u0430\u043f\u043b\u0438 \u0434\u043e\u0436\u0434\u044f"

    const-string v25, "\u0415\u0441\u043b\u0438 \u0434\u043e\u0436\u0434\u044c \u043c\u0435\u0448\u0430\u0435\u0442 \u0432\u0438\u0434\u0435\u0442\u044c \u2014 \u0443\u043c\u0435\u043d\u044c\u0448\u0438\u0442\u0435 \u0438\u043b\u0438 \u0443\u0431\u0435\u0440\u0438\u0442\u0435 \u0441\u043e\u0432\u0441\u0435\u043c"

    const-string v19, "r__rain_drops"

    const-string v22, "1."

    invoke-direct/range {v18 .. v25}, Lru/stalker/cop/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/cop/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static/range {v18 .. v18}, Lru/stalker/cop/GameSettings;->add(Lru/stalker/cop/GameSettings$Opt;)Lru/stalker/cop/GameSettings$Opt;

    move-result-object v2

    const/4 v3, 0x0

    .line 192
    invoke-virtual {v2, v3, v9}, Lru/stalker/cop/GameSettings$Opt;->range(FF)Lru/stalker/cop/GameSettings$Opt;

    .line 193
    new-instance v18, Lru/stalker/cop/GameSettings$Opt;

    sget-object v21, Lru/stalker/cop/GameSettings$Kind;->SLIDER:Lru/stalker/cop/GameSettings$Kind;

    const-string v24, "\u0414\u0430\u043b\u044c\u043d\u043e\u0441\u0442\u044c \u0447\u0430\u0441\u0442\u0438\u0446"

    const-string v25, "\u0418\u0441\u043a\u0440\u044b, \u0434\u044b\u043c \u0438 \u0430\u043d\u043e\u043c\u0430\u043b\u0438\u0438 \u0432\u0438\u0434\u043d\u044b \u0438\u0437\u0434\u0430\u043b\u0435\u043a\u0430"

    const-string v19, "r2_ls_squality"

    const-string v22, "1."

    invoke-direct/range {v18 .. v25}, Lru/stalker/cop/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/cop/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static/range {v18 .. v18}, Lru/stalker/cop/GameSettings;->add(Lru/stalker/cop/GameSettings$Opt;)Lru/stalker/cop/GameSettings$Opt;

    move-result-object v2

    const/high16 v3, 0x3f000000    # 0.5f

    .line 194
    invoke-virtual {v2, v3, v9}, Lru/stalker/cop/GameSettings$Opt;->range(FF)Lru/stalker/cop/GameSettings$Opt;

    .line 197
    new-instance v18, Lru/stalker/cop/GameSettings$Opt;

    sget-object v21, Lru/stalker/cop/GameSettings$Kind;->SLIDER:Lru/stalker/cop/GameSettings$Kind;

    const-string v24, "\u042f\u0440\u043a\u043e\u0441\u0442\u044c"

    const-string v25, "\u041e\u0431\u0449\u0430\u044f \u044f\u0440\u043a\u043e\u0441\u0442\u044c \u043a\u0430\u0440\u0442\u0438\u043d\u043a\u0438"

    const-string v19, "rs_c_brightness"

    const/16 v20, 0x3

    const-string v22, "1."

    const/16 v23, 0x0

    invoke-direct/range {v18 .. v25}, Lru/stalker/cop/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/cop/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static/range {v18 .. v18}, Lru/stalker/cop/GameSettings;->add(Lru/stalker/cop/GameSettings$Opt;)Lru/stalker/cop/GameSettings$Opt;

    move-result-object v2

    const v3, 0x3fa66666    # 1.3f

    const v4, 0x3f4ccccd    # 0.8f

    .line 198
    invoke-virtual {v2, v4, v3}, Lru/stalker/cop/GameSettings$Opt;->range(FF)Lru/stalker/cop/GameSettings$Opt;

    move-result-object v2

    const-string v3, "\u00d7"

    invoke-virtual {v2, v3}, Lru/stalker/cop/GameSettings$Opt;->unit(Ljava/lang/String;)Lru/stalker/cop/GameSettings$Opt;

    .line 199
    new-instance v5, Lru/stalker/cop/GameSettings$Opt;

    sget-object v8, Lru/stalker/cop/GameSettings$Kind;->SLIDER:Lru/stalker/cop/GameSettings$Kind;

    const-string v11, "\u041a\u043e\u043d\u0442\u0440\u0430\u0441\u0442"

    const-string v12, "\u0420\u0430\u0437\u043d\u0438\u0446\u0430 \u043c\u0435\u0436\u0434\u0443 \u0441\u0432\u0435\u0442\u043b\u044b\u043c \u0438 \u0442\u0451\u043c\u043d\u044b\u043c"

    const-string v6, "rs_c_contrast"

    const/4 v7, 0x3

    const-string v9, "1."

    const/4 v10, 0x0

    invoke-direct/range {v5 .. v12}, Lru/stalker/cop/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/cop/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static {v5}, Lru/stalker/cop/GameSettings;->add(Lru/stalker/cop/GameSettings$Opt;)Lru/stalker/cop/GameSettings$Opt;

    move-result-object v2

    const v5, 0x3fa66666    # 1.3f

    .line 200
    invoke-virtual {v2, v4, v5}, Lru/stalker/cop/GameSettings$Opt;->range(FF)Lru/stalker/cop/GameSettings$Opt;

    move-result-object v2

    invoke-virtual {v2, v3}, Lru/stalker/cop/GameSettings$Opt;->unit(Ljava/lang/String;)Lru/stalker/cop/GameSettings$Opt;

    .line 201
    new-instance v5, Lru/stalker/cop/GameSettings$Opt;

    sget-object v8, Lru/stalker/cop/GameSettings$Kind;->SLIDER:Lru/stalker/cop/GameSettings$Kind;

    const-string v11, "\u0413\u0430\u043c\u043c\u0430"

    const-string v12, "\u0421\u0432\u0435\u0442\u043b\u0435\u0435 \u0442\u0435\u043d\u0438 \u0431\u0435\u0437 \u043f\u0435\u0440\u0435\u0441\u0432\u0435\u0442\u0430 \u044f\u0440\u043a\u0438\u0445 \u043c\u0435\u0441\u0442. \u0415\u0441\u043b\u0438 \u0442\u0435\u043c\u043d\u043e \u2014 \u0441\u043d\u0430\u0447\u0430\u043b\u0430 \u0435\u0451"

    const-string v6, "rs_c_gamma"

    const-string v9, "1."

    invoke-direct/range {v5 .. v12}, Lru/stalker/cop/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/cop/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static {v5}, Lru/stalker/cop/GameSettings;->add(Lru/stalker/cop/GameSettings$Opt;)Lru/stalker/cop/GameSettings$Opt;

    move-result-object v2

    const v5, 0x3fb33333    # 1.4f

    .line 202
    invoke-virtual {v2, v4, v5}, Lru/stalker/cop/GameSettings$Opt;->range(FF)Lru/stalker/cop/GameSettings$Opt;

    move-result-object v2

    invoke-virtual {v2, v3}, Lru/stalker/cop/GameSettings$Opt;->unit(Ljava/lang/String;)Lru/stalker/cop/GameSettings$Opt;

    .line 203
    new-instance v4, Lru/stalker/cop/GameSettings$Opt;

    sget-object v7, Lru/stalker/cop/GameSettings$Kind;->CHOICE:Lru/stalker/cop/GameSettings$Kind;

    const-string v10, "\u041f\u0435\u0440\u0435\u043a\u0440\u0435\u0441\u0442\u0438\u0435"

    const-string v11, "\u041a\u0440\u0435\u0441\u0442, \u043a\u0430\u043a \u0432 \u043e\u0440\u0438\u0433\u0438\u043d\u0430\u043b\u0435, \u0438\u043b\u0438 \u0430\u043a\u043a\u0443\u0440\u0430\u0442\u043d\u0430\u044f \u0442\u043e\u0447\u043a\u0430 \u0432 \u0446\u0435\u043d\u0442\u0440\u0435 \u044d\u043a\u0440\u0430\u043d\u0430"

    const-string v5, "hud_crosshair_style"

    const/4 v6, 0x3

    const-string v8, "0"

    const/4 v9, 0x0

    invoke-direct/range {v4 .. v11}, Lru/stalker/cop/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/cop/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static {v4}, Lru/stalker/cop/GameSettings;->add(Lru/stalker/cop/GameSettings$Opt;)Lru/stalker/cop/GameSettings$Opt;

    move-result-object v2

    move-object/from16 v3, v16

    move-object/from16 v4, v17

    filled-new-array {v4, v3}, [Ljava/lang/String;

    move-result-object v3

    const-string v4, "\u041a\u0440\u0435\u0441\u0442"

    const-string v5, "\u0422\u043e\u0447\u043a\u0430"

    filled-new-array {v4, v5}, [Ljava/lang/String;

    move-result-object v4

    .line 205
    invoke-virtual {v2, v3, v4}, Lru/stalker/cop/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/cop/GameSettings$Opt;

    .line 206
    new-instance v5, Lru/stalker/cop/GameSettings$Opt;

    sget-object v8, Lru/stalker/cop/GameSettings$Kind;->CHOICE:Lru/stalker/cop/GameSettings$Kind;

    const-string v11, "\u0420\u0430\u0437\u043c\u0435\u0440 \u0442\u0435\u043a\u0441\u0442\u0430"

    const-string v12, "\u0420\u0435\u043f\u043b\u0438\u043a\u0438 \u0432 \u0440\u0430\u0437\u0433\u043e\u0432\u043e\u0440\u0435, \u0437\u0430\u0434\u0430\u043d\u0438\u044f \u0438 \u043e\u043f\u0438\u0441\u0430\u043d\u0438\u044f \u043f\u0440\u0435\u0434\u043c\u0435\u0442\u043e\u0432 \u2014 \u043a\u0440\u0443\u043f\u043d\u0435\u0435, \u0447\u0438\u0442\u0430\u0442\u044c \u0441 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430 \u0443\u0434\u043e\u0431\u043d\u0435\u0435"

    const-string v6, "ui_text_scale"

    const/4 v7, 0x3

    const-string v9, "1."

    const/4 v10, 0x0

    invoke-direct/range {v5 .. v12}, Lru/stalker/cop/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/cop/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static {v5}, Lru/stalker/cop/GameSettings;->add(Lru/stalker/cop/GameSettings$Opt;)Lru/stalker/cop/GameSettings$Opt;

    move-result-object v2

    const-string v3, "1.75"

    const-string v4, "2."

    const-string v5, "1."

    const-string v6, "1.25"

    const-string v7, "1.5"

    filled-new-array {v5, v6, v7, v3, v4}, [Ljava/lang/String;

    move-result-object v3

    const-string v4, "\u041e\u0431\u044b\u0447\u043d\u044b\u0439"

    const-string v6, "\u041a\u0440\u0443\u043f\u043d\u0435\u0435"

    const-string v7, "\u041a\u0440\u0443\u043f\u043d\u044b\u0439"

    const-string v8, "\u041e\u0447\u0435\u043d\u044c \u043a\u0440\u0443\u043f\u043d\u044b\u0439"

    const-string v9, "\u041c\u0430\u043a\u0441\u0438\u043c\u0443\u043c"

    filled-new-array {v4, v6, v7, v8, v9}, [Ljava/lang/String;

    move-result-object v4

    .line 208
    invoke-virtual {v2, v3, v4}, Lru/stalker/cop/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/cop/GameSettings$Opt;

    .line 209
    new-instance v10, Lru/stalker/cop/GameSettings$Opt;

    sget-object v13, Lru/stalker/cop/GameSettings$Kind;->SLIDER:Lru/stalker/cop/GameSettings$Kind;

    const-string v16, "\u0423\u0433\u043e\u043b \u043e\u0431\u0437\u043e\u0440\u0430"

    const-string v17, "\u0428\u0438\u0440\u0435 \u2014 \u0431\u043e\u043b\u044c\u0448\u0435 \u0432\u0438\u0434\u043d\u043e \u043f\u043e \u043a\u0440\u0430\u044f\u043c \u0448\u0438\u0440\u043e\u043a\u043e\u0433\u043e \u044d\u043a\u0440\u0430\u043d\u0430"

    const-string v11, "fov"

    const/4 v12, 0x3

    const-string v14, "67.5"

    const/4 v15, 0x1

    invoke-direct/range {v10 .. v17}, Lru/stalker/cop/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/cop/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static {v10}, Lru/stalker/cop/GameSettings;->add(Lru/stalker/cop/GameSettings$Opt;)Lru/stalker/cop/GameSettings$Opt;

    move-result-object v2

    const/high16 v3, 0x425c0000    # 55.0f

    const/high16 v4, 0x42b40000    # 90.0f

    .line 210
    invoke-virtual {v2, v3, v4}, Lru/stalker/cop/GameSettings$Opt;->range(FF)Lru/stalker/cop/GameSettings$Opt;

    move-result-object v2

    const-string v3, "\u00b0"

    invoke-virtual {v2, v3}, Lru/stalker/cop/GameSettings$Opt;->unit(Ljava/lang/String;)Lru/stalker/cop/GameSettings$Opt;

    .line 212
    new-instance v10, Lru/stalker/cop/GameSettings$Opt;

    sget-object v13, Lru/stalker/cop/GameSettings$Kind;->CHOICE:Lru/stalker/cop/GameSettings$Kind;

    const-string v16, "\u041f\u0440\u0438\u0431\u043b\u0438\u0436\u0435\u043d\u0438\u0435 \u043a\u0430\u0440\u0442\u044b \u041a\u041f\u041a"

    const-string v17, "\u041c\u0430\u0441\u0448\u0442\u0430\u0431 \u043f\u0440\u0438 \u043e\u0442\u043a\u0440\u044b\u0442\u0438\u0438 \u0442\u0435\u043a\u0443\u0449\u0435\u0439 \u043b\u043e\u043a\u0430\u0446\u0438\u0438 \u0438 \u0446\u0435\u043d\u0442\u0440\u0438\u0440\u043e\u0432\u0430\u043d\u0438\u0438 \u043d\u0430 \u0446\u0435\u043b\u0438"

    const-string v11, "pda_map_zoom"

    const-string v14, "1."

    const/4 v15, 0x0

    invoke-direct/range {v10 .. v17}, Lru/stalker/cop/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/cop/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static {v10}, Lru/stalker/cop/GameSettings;->add(Lru/stalker/cop/GameSettings$Opt;)Lru/stalker/cop/GameSettings$Opt;

    move-result-object v2

    const-string v3, "0.5"

    const-string v4, "0.75"

    const-string v6, "0.25"

    filled-new-array {v6, v3, v4, v5}, [Ljava/lang/String;

    move-result-object v3

    const-string v4, "\u0428\u0438\u0440\u0435"

    const-string v6, "\u0411\u043b\u0438\u0436\u0435"

    const-string v7, "\u041e\u0431\u0437\u043e\u0440"

    filled-new-array {v7, v4, v6, v9}, [Ljava/lang/String;

    move-result-object v4

    .line 214
    invoke-virtual {v2, v3, v4}, Lru/stalker/cop/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/cop/GameSettings$Opt;

    .line 215
    new-instance v10, Lru/stalker/cop/GameSettings$Opt;

    sget-object v13, Lru/stalker/cop/GameSettings$Kind;->CHOICE:Lru/stalker/cop/GameSettings$Kind;

    const-string v16, "\u0420\u0430\u0437\u043c\u0435\u0440 \u043c\u0435\u0442\u043e\u043a \u043a\u0430\u0440\u0442\u044b \u041a\u041f\u041a"

    const-string v17, "\u0423\u0432\u0435\u043b\u0438\u0447\u0438\u0432\u0430\u0435\u0442 \u0437\u043d\u0430\u0447\u043a\u0438 \u043d\u0430 \u0431\u043e\u043b\u044c\u0448\u043e\u0439 \u043a\u0430\u0440\u0442\u0435. \u041f\u0440\u0438\u043c\u0435\u043d\u044f\u0435\u0442\u0441\u044f \u043f\u0440\u0438 \u0441\u043b\u0435\u0434\u0443\u044e\u0449\u0435\u043c \u0437\u0430\u043f\u0443\u0441\u043a\u0435"

    const-string v11, "pda_map_spot_scale"

    const-string v14, "1."

    invoke-direct/range {v10 .. v17}, Lru/stalker/cop/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/cop/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static {v10}, Lru/stalker/cop/GameSettings;->add(Lru/stalker/cop/GameSettings$Opt;)Lru/stalker/cop/GameSettings$Opt;

    move-result-object v2

    const-string v3, "1.25"

    const-string v4, "1.5"

    filled-new-array {v5, v3, v4}, [Ljava/lang/String;

    move-result-object v3

    const-string v4, "\u041a\u0440\u0443\u043f\u043d\u0435\u0435"

    const-string v5, "\u041a\u0440\u0443\u043f\u043d\u044b\u0439"

    const-string v6, "\u041e\u0431\u044b\u0447\u043d\u044b\u0439"

    filled-new-array {v6, v4, v5}, [Ljava/lang/String;

    move-result-object v4

    .line 217
    invoke-virtual {v2, v3, v4}, Lru/stalker/cop/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/cop/GameSettings$Opt;

    .line 218
    new-instance v10, Lru/stalker/cop/GameSettings$Opt;

    sget-object v13, Lru/stalker/cop/GameSettings$Kind;->TOGGLE:Lru/stalker/cop/GameSettings$Kind;

    const-string v16, "\u0421\u0447\u0451\u0442\u0447\u0438\u043a \u043a\u0430\u0434\u0440\u043e\u0432"

    const-string v17, "\u041f\u043e\u043a\u0430\u0437\u044b\u0432\u0430\u0442\u044c \u0432 \u0438\u0433\u0440\u0435 \u0447\u0438\u0441\u043b\u043e \u043a\u0430\u0434\u0440\u043e\u0432 \u0432 \u0441\u0435\u043a\u0443\u043d\u0434\u0443"

    const-string v11, "rs_fps"

    const-string v14, "off"

    invoke-direct/range {v10 .. v17}, Lru/stalker/cop/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/cop/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static {v10}, Lru/stalker/cop/GameSettings;->add(Lru/stalker/cop/GameSettings$Opt;)Lru/stalker/cop/GameSettings$Opt;

    move-result-object v2

    .line 219
    invoke-virtual {v2, v0, v1}, Lru/stalker/cop/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/cop/GameSettings$Opt;

    .line 220
    new-instance v10, Lru/stalker/cop/GameSettings$Opt;

    sget-object v13, Lru/stalker/cop/GameSettings$Kind;->TOGGLE:Lru/stalker/cop/GameSettings$Kind;

    const-string v16, "\u0418\u043d\u0432\u0435\u0440\u0441\u0438\u044f \u043e\u0431\u0437\u043e\u0440\u0430 \u043f\u043e \u0432\u0435\u0440\u0442\u0438\u043a\u0430\u043b\u0438"

    const-string v17, "\u041f\u0430\u043b\u0435\u0446 \u0432\u0432\u0435\u0440\u0445 \u2014 \u0432\u0437\u0433\u043b\u044f\u0434 \u0432\u043d\u0438\u0437. \u0421\u043e\u0445\u0440\u0430\u043d\u044f\u0435\u0442\u0441\u044f \u0432 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0430\u0445 \u0438\u0433\u0440\u044b \u0438 \u043d\u0435 \u0441\u0431\u0440\u0430\u0441\u044b\u0432\u0430\u0435\u0442\u0441\u044f \u043f\u0435\u0440\u0435\u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043a\u043e\u0439 \u043c\u043e\u0434\u0430"

    const-string v11, "mouse_invert"

    const-string v14, "off"

    invoke-direct/range {v10 .. v17}, Lru/stalker/cop/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/cop/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static {v10}, Lru/stalker/cop/GameSettings;->add(Lru/stalker/cop/GameSettings$Opt;)Lru/stalker/cop/GameSettings$Opt;

    move-result-object v2

    .line 221
    invoke-virtual {v2, v0, v1}, Lru/stalker/cop/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/cop/GameSettings$Opt;

    .line 222
    new-instance v10, Lru/stalker/cop/GameSettings$Opt;

    sget-object v13, Lru/stalker/cop/GameSettings$Kind;->TOGGLE:Lru/stalker/cop/GameSettings$Kind;

    const-string v16, "\u0417\u0430\u0449\u0438\u0442\u0430 \u0438\u043d\u0442\u0435\u0440\u0444\u0435\u0439\u0441\u0430 \u043e\u0442 \u043f\u043e\u043b\u043e\u0441"

    const-string v17, "\u0418\u043d\u0442\u0435\u0440\u0444\u0435\u0439\u0441, \u0442\u0435\u043a\u0441\u0442 \u0438 \u0447\u0430\u0441\u0442\u0438\u0446\u044b \u043f\u043e\u043b\u0443\u0447\u0430\u044e\u0442 \u0441\u0432\u043e\u0439 \u0431\u0443\u0444\u0435\u0440 \u043d\u0430 \u043a\u0430\u0436\u0434\u044b\u0439 \u043a\u0430\u0434\u0440. \u041b\u0435\u0447\u0438\u0442 \u043f\u043e\u043b\u043e\u0441\u044b \u0438 \u0442\u0440\u0435\u0443\u0433\u043e\u043b\u044c\u043d\u0438\u043a\u0438 \u043f\u043e\u0432\u0435\u0440\u0445 \u043a\u0430\u0440\u0442\u0438\u043d\u043a\u0438. \u0412\u044b\u043a\u043b\u044e\u0447\u0430\u0439\u0442\u0435 \u0442\u043e\u043b\u044c\u043a\u043e \u0434\u043b\u044f \u0441\u0440\u0430\u0432\u043d\u0435\u043d\u0438\u044f"

    const-string v11, "r__dvb_safe"

    const-string v14, "on"

    invoke-direct/range {v10 .. v17}, Lru/stalker/cop/GameSettings$Opt;-><init>(Ljava/lang/String;ILru/stalker/cop/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    invoke-static {v10}, Lru/stalker/cop/GameSettings;->add(Lru/stalker/cop/GameSettings$Opt;)Lru/stalker/cop/GameSettings$Opt;

    move-result-object v2

    .line 223
    invoke-virtual {v2, v0, v1}, Lru/stalker/cop/GameSettings$Opt;->choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/cop/GameSettings$Opt;

    .line 236
    const-string v0, "\u0411\u0430\u043b\u0430\u043d\u0441"

    const-string v1, "\u0412\u044b\u0441\u043e\u043a\u043e"

    const-string v2, "\u041c\u0438\u043d\u0438\u043c\u0443\u043c"

    const-string v3, "\u042d\u043a\u043e\u043d\u043e\u043c\u043d\u043e"

    filled-new-array {v2, v3, v0, v1, v9}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/cop/GameSettings;->PRESET_NAMES:[Ljava/lang/String;

    .line 237
    const-string v0, "\u041a\u0430\u043a \u0432 \u043e\u0440\u0438\u0433\u0438\u043d\u0430\u043b\u0435"

    const-string v1, "\u041c\u043e\u0449\u043d\u044b\u0435 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u044b"

    const-string v2, "\u0421\u043b\u0430\u0431\u044b\u0435 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u044b"

    const-string v3, "\u041c\u0435\u043d\u044c\u0448\u0435 \u043d\u0430\u0433\u0440\u0435\u0432"

    const-string v4, "\u041a\u0440\u0430\u0441\u0438\u0432\u043e \u0438 \u0440\u043e\u0432\u043d\u043e"

    filled-new-array {v2, v3, v4, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/cop/GameSettings;->PRESET_NOTES:[Ljava/lang/String;

    const/16 v0, 0x258

    const/4 v1, 0x0

    const/16 v2, 0x1e0

    .line 245
    filled-new-array {v2, v0, v1, v1, v1}, [I

    move-result-object v0

    sput-object v0, Lru/stalker/cop/GameSettings;->PRESET_RES:[I

    .line 249
    const-string v24, "r2_sun_shadows"

    const-string v25, "renderer"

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

    filled-new-array/range {v1 .. v25}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/cop/GameSettings;->PRESET_KEYS:[Ljava/lang/String;

    .line 257
    const-string v24, "off"

    const-string v25, "renderer_r1"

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

    const-string v22, "on"

    const-string v23, "0.5"

    filled-new-array/range {v1 .. v25}, [Ljava/lang/String;

    move-result-object v0

    const-string v24, "on"

    const-string v25, "renderer_r1"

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

    const-string v22, "on"

    const-string v23, "0.75"

    filled-new-array/range {v1 .. v25}, [Ljava/lang/String;

    move-result-object v1

    const-string v25, "on"

    const-string v26, "renderer_r1"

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

    const-string v23, "on"

    const-string v24, "0.85"

    filled-new-array/range {v2 .. v26}, [Ljava/lang/String;

    move-result-object v2

    const-string v26, "on"

    const-string v27, "renderer_r3"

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

    filled-new-array/range {v3 .. v27}, [Ljava/lang/String;

    move-result-object v3

    const-string v27, "on"

    const-string v28, "renderer_r3"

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

    filled-new-array/range {v4 .. v28}, [Ljava/lang/String;

    move-result-object v4

    filled-new-array {v0, v1, v2, v3, v4}, [[Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/cop/GameSettings;->PRESET_VALUES:[[Ljava/lang/String;

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 633
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method private static add(Lru/stalker/cop/GameSettings$Opt;)Lru/stalker/cop/GameSettings$Opt;
    .locals 2

    .line 118
    sget-object v0, Lru/stalker/cop/GameSettings;->ALL:Ljava/util/List;

    invoke-interface {v0, p0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    sget-object v0, Lru/stalker/cop/GameSettings;->BY_KEY:Ljava/util/Map;

    iget-object v1, p0, Lru/stalker/cop/GameSettings$Opt;->key:Ljava/lang/String;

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

    .line 527
    invoke-static {p0}, Lru/stalker/cop/GameSettings;->pending(Landroid/content/Context;)Ljava/util/Map;

    move-result-object v0

    .line 528
    invoke-interface {v0}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 529
    :cond_0
    invoke-static {p1, v0}, Lru/stalker/cop/GameSettings;->write(Ljava/io/File;Ljava/util/Map;)V

    .line 530
    invoke-static {p0}, Lru/stalker/cop/GameSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    const-string p1, "gset_pending"

    invoke-interface {p0, p1}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p0

    invoke-interface {p0}, Landroid/content/SharedPreferences$Editor;->apply()V

    return-void
.end method

.method static current(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 400
    invoke-static {p0}, Lru/stalker/cop/GameSettings;->pending(Landroid/content/Context;)Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    if-eqz p0, :cond_0

    return-object p0

    .line 402
    :cond_0
    invoke-static {p1}, Lru/stalker/cop/GameSettings;->userLtx(Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 403
    invoke-static {p0}, Lru/stalker/cop/GameSettings;->read(Ljava/io/File;)Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0, p2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Ljava/lang/String;

    goto :goto_0

    :cond_1
    const/4 p0, 0x0

    :goto_0
    if-eqz p0, :cond_2

    .line 404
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

    .line 315
    :goto_0
    sget-object v2, Lru/stalker/cop/GameSettings;->PRESET_KEYS:[Ljava/lang/String;

    array-length v3, v2

    if-ge v1, v3, :cond_2

    .line 316
    aget-object v2, v2, v1

    invoke-virtual {v2, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_1

    sget-object v0, Lru/stalker/cop/GameSettings;->PRESET_VALUES:[[Ljava/lang/String;

    aget-object p0, v0, p0

    aget-object p0, p0, v1

    invoke-static {p1, p2, p0}, Lru/stalker/cop/GameSettings;->same(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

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

    .line 627
    sget-object v0, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {p0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string v1, "%.3f"

    invoke-static {v0, v1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 628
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

    .line 629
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

    .line 497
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

    .line 345
    sget-object v0, Lru/stalker/cop/GameSettings;->ALL:Ljava/util/List;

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

    check-cast v4, Lru/stalker/cop/GameSettings$Opt;

    .line 346
    iget v5, v4, Lru/stalker/cop/GameSettings$Opt;->cost:I

    if-nez v5, :cond_0

    goto :goto_0

    .line 347
    :cond_0
    iget v5, v4, Lru/stalker/cop/GameSettings$Opt;->cost:I

    iget v6, v4, Lru/stalker/cop/GameSettings$Opt;->cost:I

    mul-int/2addr v5, v6

    int-to-float v5, v5

    .line 348
    iget-object v6, v4, Lru/stalker/cop/GameSettings$Opt;->key:Ljava/lang/String;

    invoke-interface {p0, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Ljava/lang/String;

    invoke-virtual {v4, v6}, Lru/stalker/cop/GameSettings$Opt;->level(Ljava/lang/String;)F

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

    .line 353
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

    .line 354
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

    .line 356
    invoke-static {p0, v3}, Ljava/lang/Math;->min(FF)F

    move-result p0

    invoke-static {v1, p0}, Ljava/lang/Math;->max(FF)F

    move-result p0

    return p0
.end method

.method static inPreset(Ljava/lang/String;)Z
    .locals 5

    .line 321
    sget-object v0, Lru/stalker/cop/GameSettings;->PRESET_KEYS:[Ljava/lang/String;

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

    .line 371
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 372
    sget-object v1, Lru/stalker/cop/GameSettings;->ALL:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_0

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/cop/GameSettings$Opt;

    iget-object v3, v2, Lru/stalker/cop/GameSettings$Opt;->key:Ljava/lang/String;

    iget-object v2, v2, Lru/stalker/cop/GameSettings$Opt;->def:Ljava/lang/String;

    invoke-interface {v0, v3, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 373
    :cond_0
    invoke-static {p1}, Lru/stalker/cop/GameSettings;->userLtx(Ljava/io/File;)Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_2

    .line 375
    invoke-static {p1}, Lru/stalker/cop/GameSettings;->read(Ljava/io/File;)Ljava/util/Map;

    move-result-object p1

    .line 376
    sget-object v1, Lru/stalker/cop/GameSettings;->ALL:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_1
    :goto_1
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/cop/GameSettings$Opt;

    .line 377
    iget-object v3, v2, Lru/stalker/cop/GameSettings$Opt;->key:Ljava/lang/String;

    invoke-interface {p1, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_1

    .line 378
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-nez v4, :cond_1

    iget-object v2, v2, Lru/stalker/cop/GameSettings$Opt;->key:Ljava/lang/String;

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1

    .line 381
    :cond_2
    invoke-static {p0}, Lru/stalker/cop/GameSettings;->pending(Landroid/content/Context;)Ljava/util/Map;

    move-result-object p0

    invoke-interface {v0, p0}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    return-object v0
.end method

.method static loadName(F)Ljava/lang/String;
    .locals 1

    const v0, 0x3e99999a    # 0.3f

    cmpg-float v0, p0, v0

    if-gez v0, :cond_0

    .line 360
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

    .line 303
    :goto_0
    sget-object v2, Lru/stalker/cop/GameSettings;->PRESET_VALUES:[[Ljava/lang/String;

    array-length v2, v2

    if-ge v1, v2, :cond_2

    const/4 v2, 0x1

    move v3, v0

    .line 305
    :goto_1
    sget-object v4, Lru/stalker/cop/GameSettings;->PRESET_KEYS:[Ljava/lang/String;

    array-length v5, v4

    if-ge v3, v5, :cond_0

    if-eqz v2, :cond_0

    .line 306
    aget-object v2, v4, v3

    invoke-interface {p0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    sget-object v5, Lru/stalker/cop/GameSettings;->PRESET_VALUES:[[Ljava/lang/String;

    aget-object v5, v5, v1

    aget-object v5, v5, v3

    invoke-static {v2, v4, v5}, Lru/stalker/cop/GameSettings;->same(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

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

.method static migrateGamepadY(Landroid/content/Context;Ljava/io/File;)V
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 412
    invoke-static {p0}, Lru/stalker/cop/GameSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    const/4 v1, 0x0

    .line 415
    const-string v2, "gpad_y_mig2"

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 416
    :cond_0
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v1, 0x1

    invoke-interface {v0, v2, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 417
    invoke-static {p1}, Lru/stalker/cop/GameSettings;->read(Ljava/io/File;)Ljava/util/Map;

    move-result-object v0

    const-string v1, "gamepad_stick_sens_y"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_1

    .line 418
    const-string v2, "0.7"

    invoke-static {v0, v2}, Lru/stalker/cop/GameSettings;->sameNumber(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    invoke-static {p0}, Lru/stalker/cop/GameSettings;->pending(Landroid/content/Context;)Ljava/util/Map;

    move-result-object p0

    invoke-interface {p0, v1}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    .line 419
    new-instance p0, Ljava/util/HashMap;

    invoke-direct {p0}, Ljava/util/HashMap;-><init>()V

    .line 420
    const-string v0, "0.16"

    invoke-interface {p0, v1, v0}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 421
    invoke-static {p1, p0}, Lru/stalker/cop/GameSettings;->write(Ljava/io/File;Ljava/util/Map;)V

    :cond_1
    :goto_0
    return-void
.end method

.method static migrateStaticLight(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;)Z
    .locals 5

    .line 443
    invoke-static {p0}, Lru/stalker/cop/GameSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 444
    const-string v1, "r1_mig"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_0

    return v2

    .line 445
    :cond_0
    invoke-static {p1}, Lru/stalker/cop/GameSettings;->userLtx(Ljava/io/File;)Ljava/io/File;

    move-result-object v3

    if-eqz v3, :cond_4

    .line 446
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-eqz v4, :cond_4

    if-eqz p2, :cond_4

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v4

    if-eqz v4, :cond_1

    goto :goto_0

    .line 447
    :cond_1
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v4, 0x1

    invoke-interface {v0, v1, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 448
    invoke-static {p2}, Lru/stalker/cop/GameSettings;->strongGpu(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_4

    invoke-static {p0}, Lru/stalker/cop/GameSettings;->pending(Landroid/content/Context;)Ljava/util/Map;

    move-result-object p2

    const-string v0, "renderer"

    invoke-interface {p2, v0}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_2

    goto :goto_0

    .line 449
    :cond_2
    invoke-static {v3}, Lru/stalker/cop/GameSettings;->read(Ljava/io/File;)Ljava/util/Map;

    move-result-object p2

    invoke-interface {p2, v0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    if-eqz p2, :cond_4

    .line 450
    const-string v1, "renderer_r"

    invoke-virtual {p2, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    const-string v1, "renderer_r1"

    invoke-virtual {p2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p2

    if-eqz p2, :cond_3

    goto :goto_0

    .line 451
    :cond_3
    new-instance p2, Ljava/util/HashMap;

    invoke-direct {p2}, Ljava/util/HashMap;-><init>()V

    .line 452
    invoke-interface {p2, v0, v1}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 453
    invoke-static {p0, p1, p2}, Lru/stalker/cop/GameSettings;->set(Landroid/content/Context;Ljava/io/File;Ljava/util/Map;)V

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

    .line 426
    invoke-static {p0}, Lru/stalker/cop/GameSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const/4 v0, 0x0

    .line 427
    const-string v1, "sun_shadow_mig"

    invoke-interface {p0, v1, v0}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_0

    return-void

    .line 428
    :cond_0
    invoke-static {p1}, Lru/stalker/cop/GameSettings;->read(Ljava/io/File;)Ljava/util/Map;

    move-result-object v0

    const-string v2, "r2_sun"

    invoke-interface {v0, v2}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    const-string v3, "off"

    invoke-virtual {v3, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_1

    .line 429
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 430
    const-string v4, "on"

    invoke-interface {v0, v2, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 431
    const-string v2, "r2_sun_shadows"

    invoke-interface {v0, v2, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 432
    invoke-static {p1, v0}, Lru/stalker/cop/GameSettings;->write(Ljava/io/File;Ljava/util/Map;)V

    .line 434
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

    .line 328
    :goto_0
    sget-object v4, Lru/stalker/cop/GameSettings;->PRESET_VALUES:[[Ljava/lang/String;

    array-length v4, v4

    if-ge v3, v4, :cond_3

    move v4, v2

    move v5, v4

    .line 330
    :goto_1
    sget-object v6, Lru/stalker/cop/GameSettings;->PRESET_KEYS:[Ljava/lang/String;

    array-length v7, v6

    if-ge v4, v7, :cond_1

    .line 331
    aget-object v6, v6, v4

    invoke-interface {p0, v6}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Ljava/lang/String;

    sget-object v8, Lru/stalker/cop/GameSettings;->PRESET_VALUES:[[Ljava/lang/String;

    aget-object v8, v8, v3

    aget-object v8, v8, v4

    invoke-static {v6, v7, v8}, Lru/stalker/cop/GameSettings;->same(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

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

.method static opt(Ljava/lang/String;)Lru/stalker/cop/GameSettings$Opt;
    .locals 1

    .line 226
    sget-object v0, Lru/stalker/cop/GameSettings;->BY_KEY:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p0

    check-cast p0, Lru/stalker/cop/GameSettings$Opt;

    return-object p0
.end method

.method static parse(Ljava/lang/String;F)F
    .locals 0

    if-nez p0, :cond_0

    goto :goto_0

    .line 611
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

    .line 534
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    .line 535
    invoke-static {p0}, Lru/stalker/cop/GameSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object p0

    const-string v1, "gset_pending"

    const/4 v2, 0x0

    invoke-interface {p0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_0

    goto :goto_1

    .line 538
    :cond_0
    :try_start_0
    new-instance v1, Lorg/json/JSONObject;

    invoke-direct {v1, p0}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V

    .line 539
    invoke-virtual {v1}, Lorg/json/JSONObject;->keys()Ljava/util/Iterator;

    move-result-object p0

    :goto_0
    invoke-interface {p0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    .line 540
    invoke-interface {p0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    .line 541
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

    .line 548
    const-string v0, "launcher_cop"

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

    .line 296
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    const/4 v1, 0x0

    .line 297
    :goto_0
    sget-object v2, Lru/stalker/cop/GameSettings;->PRESET_KEYS:[Ljava/lang/String;

    array-length v3, v2

    if-ge v1, v3, :cond_0

    aget-object v2, v2, v1

    sget-object v3, Lru/stalker/cop/GameSettings;->PRESET_VALUES:[[Ljava/lang/String;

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

    .line 553
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 554
    invoke-static {p0}, Lru/stalker/cop/GameFiles;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_0

    goto :goto_2

    .line 556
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

    .line 557
    invoke-virtual {v4}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v4

    .line 558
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

    .line 559
    invoke-virtual {v4, v5}, Ljava/lang/String;->indexOf(I)I

    move-result v5

    if-gtz v5, :cond_2

    goto :goto_1

    .line 561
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

    .line 621
    :cond_0
    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p2}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v0, v1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    return p0

    .line 622
    :cond_1
    invoke-static {p1, p2}, Lru/stalker/cop/GameSettings;->sameNumber(Ljava/lang/String;Ljava/lang/String;)Z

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

    .line 616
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
            "Lru/stalker/cop/GameSettings$Opt;",
            ">;"
        }
    .end annotation

    .line 229
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 230
    sget-object v1, Lru/stalker/cop/GameSettings;->ALL:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_0
    :goto_0
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_1

    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/cop/GameSettings$Opt;

    iget v3, v2, Lru/stalker/cop/GameSettings$Opt;->section:I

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

    .line 387
    invoke-interface {p2}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 388
    :cond_0
    invoke-static {p0}, Lru/stalker/cop/GameSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 389
    invoke-static {p0}, Lru/stalker/cop/GameSettings;->pending(Landroid/content/Context;)Ljava/util/Map;

    move-result-object p0

    .line 390
    invoke-interface {p0, p2}, Ljava/util/Map;->putAll(Ljava/util/Map;)V

    .line 391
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

    .line 392
    invoke-static {p1}, Lru/stalker/cop/GameSettings;->userLtx(Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    if-eqz p0, :cond_1

    .line 394
    :try_start_0
    invoke-static {p0, p2}, Lru/stalker/cop/GameSettings;->write(Ljava/io/File;Ljava/util/Map;)V
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :cond_1
    :goto_0
    return-void
.end method

.method static strongGpu(Ljava/lang/String;)Z
    .locals 6

    .line 509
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

    .line 510
    const-string v1, "Adreno (\\d+)"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 511
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    const/16 v3, 0x2d5

    const/16 v4, 0x2d0

    const/4 v5, 0x1

    if-eqz v2, :cond_3

    .line 512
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

    .line 515
    :cond_3
    const-string v1, "Immortalis"

    invoke-virtual {p0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-eqz v1, :cond_4

    return v5

    .line 516
    :cond_4
    const-string v1, "Mali-G(\\d+)"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v1

    .line 517
    invoke-virtual {v1}, Ljava/util/regex/Matcher;->find()Z

    move-result v2

    if-eqz v2, :cond_7

    .line 518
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

    .line 521
    :cond_7
    const-string v1, "Xclipse (\\d+)"

    invoke-static {v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v1

    invoke-virtual {v1, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object p0

    .line 522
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

    .line 464
    invoke-static {p0}, Lru/stalker/cop/GameSettings;->prefs(Landroid/content/Context;)Landroid/content/SharedPreferences;

    move-result-object v0

    .line 465
    const-string v1, "fx_unforce_0360"

    const/4 v2, 0x0

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v3

    if-eqz v3, :cond_0

    return v2

    .line 466
    :cond_0
    invoke-static {p1}, Lru/stalker/cop/GameSettings;->userLtx(Ljava/io/File;)Ljava/io/File;

    move-result-object v3

    if-eqz v3, :cond_b

    .line 467
    invoke-virtual {v3}, Ljava/io/File;->exists()Z

    move-result v4

    if-nez v4, :cond_1

    goto/16 :goto_4

    .line 468
    :cond_1
    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const/4 v4, 0x1

    invoke-interface {v0, v1, v4}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 469
    invoke-static {v3}, Lru/stalker/cop/GameSettings;->read(Ljava/io/File;)Ljava/util/Map;

    move-result-object v0

    .line 470
    const-string v1, "renderer"

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Ljava/lang/String;

    if-eqz v3, :cond_b

    .line 471
    const-string v5, "renderer_r1"

    invoke-virtual {v3}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v5, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_2

    goto/16 :goto_4

    .line 472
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

    .line 475
    :goto_0
    sget-object v8, Lru/stalker/cop/GameSettings;->PRESET_VALUES:[[Ljava/lang/String;

    array-length v8, v8

    if-ge v7, v8, :cond_6

    move v8, v2

    move v9, v8

    .line 477
    :goto_1
    sget-object v10, Lru/stalker/cop/GameSettings;->PRESET_KEYS:[Ljava/lang/String;

    array-length v11, v10

    if-ge v8, v11, :cond_4

    .line 478
    aget-object v11, v10, v8

    invoke-interface {v3, v11}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_3

    aget-object v11, v10, v8

    invoke-virtual {v1, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v11

    if-nez v11, :cond_3

    aget-object v10, v10, v8

    .line 479
    invoke-interface {v0, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v11

    check-cast v11, Ljava/lang/String;

    sget-object v12, Lru/stalker/cop/GameSettings;->PRESET_VALUES:[[Ljava/lang/String;

    aget-object v12, v12, v7

    aget-object v12, v12, v8

    invoke-static {v10, v11, v12}, Lru/stalker/cop/GameSettings;->same(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;)Z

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

    .line 484
    :cond_6
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    .line 485
    :goto_2
    sget-object v6, Lru/stalker/cop/GameSettings;->PRESET_KEYS:[Ljava/lang/String;

    array-length v7, v6

    if-ge v2, v7, :cond_9

    .line 486
    aget-object v7, v6, v2

    invoke-interface {v3, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_7

    goto :goto_3

    .line 487
    :cond_7
    sget-object v7, Lru/stalker/cop/GameSettings;->PRESET_VALUES:[[Ljava/lang/String;

    aget-object v8, v7, v5

    aget-object v8, v8, v2

    invoke-static {v8}, Lru/stalker/cop/GameSettings;->fxRank(Ljava/lang/String;)I

    move-result v8

    aget-object v9, v6, v2

    invoke-interface {v0, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-static {v9}, Lru/stalker/cop/GameSettings;->fxRank(Ljava/lang/String;)I

    move-result v9

    if-ltz v8, :cond_8

    if-ltz v9, :cond_8

    if-ge v8, v9, :cond_8

    .line 488
    aget-object v6, v6, v2

    aget-object v7, v7, v5

    aget-object v7, v7, v2

    invoke-interface {v1, v6, v7}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_8
    :goto_3
    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 490
    :cond_9
    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_a

    invoke-static {p0, p1, v1}, Lru/stalker/cop/GameSettings;->set(Landroid/content/Context;Ljava/io/File;Ljava/util/Map;)V

    :cond_a
    return v4

    :cond_b
    :goto_4
    return v2
.end method

.method static userLtx(Ljava/io/File;)Ljava/io/File;
    .locals 2

    if-nez p0, :cond_0

    const/4 p0, 0x0

    return-object p0

    .line 366
    :cond_0
    new-instance v0, Ljava/io/File;

    invoke-static {p0}, Lru/stalker/cop/GameFiles;->appdata(Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    const-string v1, "user.ltx"

    invoke-direct {v0, p0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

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

    .line 572
    invoke-static {p0}, Lru/stalker/cop/GameFiles;->readText(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    .line 573
    const-string v0, "rs_fullscreen on\r\nrs_always_active on\r\nmouse_sens 0.12\r\n"

    .line 574
    :cond_0
    const-string v1, "\r\n"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v2

    const-string v3, "\n"

    if-eqz v2, :cond_1

    goto :goto_0

    :cond_1
    move-object v1, v3

    .line 575
    :goto_0
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 576
    invoke-virtual {v0, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    array-length v3, v0

    const/4 v4, 0x0

    move v5, v4

    :goto_1
    const/4 v6, 0x1

    if-ge v5, v3, :cond_4

    aget-object v7, v0, v5

    .line 577
    const-string v8, "\r"

    invoke-virtual {v7, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_2

    invoke-virtual {v7}, Ljava/lang/String;->length()I

    move-result v8

    sub-int/2addr v8, v6

    invoke-virtual {v7, v4, v8}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v7

    .line 578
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

    .line 580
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

    .line 581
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

    .line 582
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

    .line 584
    :goto_3
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result v9

    if-ge v7, v9, :cond_8

    .line 585
    invoke-interface {v2, v7}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v9

    check-cast v9, Ljava/lang/String;

    invoke-virtual {v9}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v9

    .line 586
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

    .line 588
    invoke-interface {v2, v3}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 590
    :cond_9
    new-instance p1, Ljava/lang/StringBuilder;

    invoke-direct {p1}, Ljava/lang/StringBuilder;-><init>()V

    .line 591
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

    .line 592
    :cond_a
    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v0

    if-eqz v0, :cond_c

    .line 593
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

    .line 594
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

    .line 595
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v1}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V

    .line 596
    :try_start_0
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-virtual {v2, v3}, Ljava/lang/String;->getBytes(Ljava/nio/charset/Charset;)[B

    move-result-object v2

    invoke-virtual {v0, v2}, Ljava/io/OutputStream;->write([B)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 597
    :try_start_1
    move-object v2, v0

    check-cast v2, Ljava/io/FileOutputStream;

    invoke-virtual {v0}, Ljava/io/FileOutputStream;->getFD()Ljava/io/FileDescriptor;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/FileDescriptor;->sync()V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 598
    :catch_0
    invoke-virtual {v0}, Ljava/io/OutputStream;->close()V

    .line 599
    invoke-virtual {v1, p0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-nez v0, :cond_d

    .line 601
    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p0, p1}, Lru/stalker/cop/GameFiles;->writeText(Ljava/io/File;Ljava/lang/String;)V

    .line 603
    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    :cond_d
    return-void

    :catchall_0
    move-exception p0

    .line 595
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
