.class final Lru/stalker/anomaly/ModCheck;
.super Ljava/lang/Object;
.source "ModCheck.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/anomaly/ModCheck$Ref;,
        Lru/stalker/anomaly/ModCheck$Report;,
        Lru/stalker/anomaly/ModCheck$Files;,
        Lru/stalker/anomaly/ModCheck$BuildReport;,
        Lru/stalker/anomaly/ModCheck$Overlap;,
        Lru/stalker/anomaly/ModCheck$Finding;
    }
.end annotation


# static fields
.field private static final ADD_CB:Ljava/util/regex/Pattern;

.field private static final CALL:Ljava/util/regex/Pattern;

.field private static final DEFINE:Ljava/util/regex/Pattern;

.field static final ERROR:I = 0x3

.field private static final FOR_VARS:Ljava/util/regex/Pattern;

.field private static final FUNC_ARGS:Ljava/util/regex/Pattern;

.field static final GOOD:I = 0x1

.field static final INFO:I = 0x0

.field private static final KNOWN_LIBS:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final LOCAL:Ljava/util/regex/Pattern;

.field private static final LTX_SECT:Ljava/util/regex/Pattern;

.field private static final LUA_COMMENT:Ljava/util/regex/Pattern;

.field private static final LUA_STD:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field private static final LUA_STRING:Ljava/util/regex/Pattern;

.field private static final REG_CB:Ljava/util/regex/Pattern;

.field static final V_BROKEN:I = 0x3

.field static final V_NOTES:I = 0x1

.field static final V_OK:I = 0x0

.field static final V_PARTIAL:I = 0x2

.field static final WARN:I = 0x2

.field private static ref:Lru/stalker/anomaly/ModCheck$Ref;


# direct methods
.method static constructor <clinit>()V
    .locals 45

    .line 127
    new-instance v0, Ljava/util/HashSet;

    const-string v43, "rx_utils"

    const-string v44, "smart_terrain"

    const-string v1, "string"

    const-string v2, "table"

    const-string v3, "math"

    const-string v4, "os"

    const-string v5, "io"

    const-string v6, "bit"

    const-string v7, "coroutine"

    const-string v8, "debug"

    const-string v9, "jit"

    const-string v10, "ffi"

    const-string v11, "utf8"

    const-string v12, "package"

    const-string v13, "_g"

    const-string v14, "_G"

    const-string v15, "self"

    const-string v16, "this"

    const-string v17, "fs"

    const-string v18, "ui_events"

    const-string v19, "key_bindings"

    const-string v20, "dik_to_bind"

    const-string v21, "callback"

    const-string v22, "clsid"

    const-string v23, "anim"

    const-string v24, "move"

    const-string v25, "look"

    const-string v26, "cond"

    const-string v27, "act"

    const-string v28, "object"

    const-string v29, "snd_type"

    const-string v30, "stalker_ids"

    const-string v31, "ini_file"

    const-string v32, "db"

    const-string v33, "xr_logic"

    const-string v34, "marshal"

    const-string v35, "lfs"

    const-string v36, "char"

    const-string v37, "global_flags"

    const-string v38, "game_object"

    const-string v39, "DIK_keys"

    const-string v40, "ui"

    const-string v41, "story_ids"

    const-string v42, "time_global"

    filled-new-array/range {v1 .. v44}, [Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/util/Arrays;->asList([Ljava/lang/Object;)Ljava/util/List;

    move-result-object v1

    invoke-direct {v0, v1}, Ljava/util/HashSet;-><init>(Ljava/util/Collection;)V

    sput-object v0, Lru/stalker/anomaly/ModCheck;->LUA_STD:Ljava/util/Set;

    .line 133
    const-string v0, "(?<![\\w.:])([A-Za-z_][A-Za-z0-9_]*)\\.([A-Za-z_][A-Za-z0-9_]*)\\s*\\("

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/ModCheck;->CALL:Ljava/util/regex/Pattern;

    .line 134
    const-string v0, "(?m)^\\s*(?:function\\s+([A-Za-z_][A-Za-z0-9_]*)\\.([A-Za-z_][A-Za-z0-9_]*)\\s*\\(|([A-Za-z_][A-Za-z0-9_]*)\\.([A-Za-z_][A-Za-z0-9_]*)\\s*=[^=])"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/ModCheck;->DEFINE:Ljava/util/regex/Pattern;

    .line 135
    const-string v0, "\\blocal\\s+([A-Za-z_][A-Za-z0-9_]*(?:\\s*,\\s*[A-Za-z_][A-Za-z0-9_]*)*)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/ModCheck;->LOCAL:Ljava/util/regex/Pattern;

    .line 136
    const-string v0, "function\\s*[A-Za-z0-9_.:]*\\s*\\(([^)]*)\\)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/ModCheck;->FUNC_ARGS:Ljava/util/regex/Pattern;

    .line 137
    const-string v0, "\\bfor\\s+([A-Za-z_][A-Za-z0-9_]*(?:\\s*,\\s*[A-Za-z_][A-Za-z0-9_]*)*)\\s+in\\b"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/ModCheck;->FOR_VARS:Ljava/util/regex/Pattern;

    .line 138
    const-string v0, "RegisterScriptCallback\\s*\\(\\s*\"([A-Za-z0-9_]+)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/ModCheck;->REG_CB:Ljava/util/regex/Pattern;

    .line 139
    const-string v0, "(?:AddScriptCallback|callback_add)\\s*\\(\\s*\"([A-Za-z0-9_]+)\""

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/ModCheck;->ADD_CB:Ljava/util/regex/Pattern;

    .line 140
    const-string v0, "(?m)^\\s*([!@]*)\\[([^\\]]+)\\]"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/ModCheck;->LTX_SECT:Ljava/util/regex/Pattern;

    .line 141
    const-string v0, "--\\[(=*)\\[.*?\\]\\1\\]|--[^\\n]*"

    const/16 v1, 0x20

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/ModCheck;->LUA_COMMENT:Ljava/util/regex/Pattern;

    .line 142
    const-string v0, "\"(?:[^\"\\\\\\n]|\\\\.)*\"|\'(?:[^\'\\\\\\n]|\\\\.)*\'|\\[(=*)\\[.*?\\]\\1\\]"

    invoke-static {v0, v1}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;I)Ljava/util/regex/Pattern;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/ModCheck;->LUA_STRING:Ljava/util/regex/Pattern;

    .line 379
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    sput-object v0, Lru/stalker/anomaly/ModCheck;->KNOWN_LIBS:Ljava/util/Map;

    .line 381
    const-string v1, "ui_mcm"

    const-string v2, "MCM \u2014 \u043c\u0435\u043d\u044e \u043d\u0430\u0441\u0442\u0440\u043e\u0435\u043a \u043c\u043e\u0434\u043e\u0432"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 382
    const-string v1, "trader_autoinject"

    const-string v2, "Trader Auto Inject"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 383
    const-string v1, "magazine_binder"

    const-string v2, "Mags Redux"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 384
    const-string v1, "magazines"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 385
    const-string v1, "arti_jamming"

    const-string v2, "Weapon Parts Overhaul"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 386
    const-string v1, "demonized_geometry_ray"

    const-string v2, "\u0431\u0438\u0431\u043b\u0438\u043e\u0442\u0435\u043a\u0438 Demonized"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 387
    const-string v1, "zzz_player_injuries"

    const-string v2, "Body Health System"

    invoke-interface {v0, v1, v2}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 33
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static build(Landroid/content/Context;Lru/stalker/anomaly/ModLibrary;Ljava/util/List;Ljava/util/Map;)Lru/stalker/anomaly/ModCheck$BuildReport;
    .locals 18
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/content/Context;",
            "Lru/stalker/anomaly/ModLibrary;",
            "Ljava/util/List<",
            "Lru/stalker/anomaly/ModLibrary$Mod;",
            ">;",
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Lru/stalker/anomaly/ModCheck$Report;",
            ">;)",
            "Lru/stalker/anomaly/ModCheck$BuildReport;"
        }
    .end annotation

    move-object/from16 v0, p3

    .line 397
    invoke-static/range {p0 .. p0}, Lru/stalker/anomaly/ModCheck;->ref(Landroid/content/Context;)Lru/stalker/anomaly/ModCheck$Ref;

    move-result-object v1

    .line 398
    new-instance v2, Lru/stalker/anomaly/ModCheck$BuildReport;

    invoke-direct {v2}, Lru/stalker/anomaly/ModCheck$BuildReport;-><init>()V

    .line 400
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    new-instance v5, Ljava/util/HashSet;

    invoke-direct {v5}, Ljava/util/HashSet;-><init>()V

    new-instance v6, Ljava/util/HashSet;

    invoke-direct {v6}, Ljava/util/HashSet;-><init>()V

    .line 402
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    const/4 v9, 0x0

    :cond_0
    :goto_0
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    const-string v11, "ui_mcm"

    if-eqz v10, :cond_2

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lru/stalker/anomaly/ModLibrary$Mod;

    .line 403
    iget-object v10, v10, Lru/stalker/anomaly/ModLibrary$Mod;->id:Ljava/lang/String;

    invoke-interface {v0, v10}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lru/stalker/anomaly/ModCheck$Report;

    if-nez v10, :cond_1

    goto :goto_0

    .line 405
    :cond_1
    iget-object v13, v10, Lru/stalker/anomaly/ModCheck$Report;->provides:Ljava/util/Set;

    invoke-interface {v3, v13}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 406
    iget-object v13, v10, Lru/stalker/anomaly/ModCheck$Report;->defines:Ljava/util/Set;

    invoke-interface {v4, v13}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 407
    iget-object v13, v10, Lru/stalker/anomaly/ModCheck$Report;->sectionsAdded:Ljava/util/Set;

    invoke-interface {v5, v13}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 408
    iget-object v13, v10, Lru/stalker/anomaly/ModCheck$Report;->callbacksAdded:Ljava/util/Set;

    invoke-interface {v6, v13}, Ljava/util/Set;->addAll(Ljava/util/Collection;)Z

    .line 409
    iget-object v10, v10, Lru/stalker/anomaly/ModCheck$Report;->provides:Ljava/util/Set;

    invoke-interface {v10, v11}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_0

    const/4 v9, 0x1

    goto :goto_0

    .line 411
    :cond_2
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v7

    :goto_1
    invoke-interface {v7}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_18

    invoke-interface {v7}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lru/stalker/anomaly/ModLibrary$Mod;

    .line 412
    iget-object v15, v10, Lru/stalker/anomaly/ModLibrary$Mod;->id:Ljava/lang/String;

    invoke-interface {v0, v15}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v15

    check-cast v15, Lru/stalker/anomaly/ModCheck$Report;

    if-nez v15, :cond_3

    goto :goto_1

    .line 414
    :cond_3
    iget-object v10, v10, Lru/stalker/anomaly/ModLibrary$Mod;->id:Ljava/lang/String;

    .line 416
    new-instance v12, Ljava/util/ArrayList;

    invoke-direct {v12}, Ljava/util/ArrayList;-><init>()V

    new-instance v13, Ljava/util/ArrayList;

    invoke-direct {v13}, Ljava/util/ArrayList;-><init>()V

    .line 417
    iget-object v14, v15, Lru/stalker/anomaly/ModCheck$Report;->needsFuncs:Ljava/util/Map;

    invoke-interface {v14}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v14

    invoke-interface {v14}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v14

    :goto_2
    invoke-interface {v14}, Ljava/util/Iterator;->hasNext()Z

    move-result v16

    if-eqz v16, :cond_7

    invoke-interface {v14}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v16

    check-cast v16, Ljava/util/Map$Entry;

    .line 418
    invoke-interface/range {v16 .. v16}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    invoke-interface {v4, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_4

    goto :goto_2

    .line 419
    :cond_4
    invoke-interface/range {v16 .. v16}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Ljava/lang/String;

    invoke-interface/range {v16 .. v16}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v17

    move-object/from16 v0, v17

    check-cast v0, Ljava/lang/String;

    move-object/from16 v17, v4

    const/16 v4, 0x2e

    invoke-virtual {v0, v4}, Ljava/lang/String;->indexOf(I)I

    move-result v0

    const/4 v4, 0x0

    invoke-virtual {v8, v4, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    .line 420
    iget-object v4, v1, Lru/stalker/anomaly/ModCheck$Ref;->namespaces:Ljava/util/Set;

    invoke-interface {v4, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v4

    if-eqz v4, :cond_5

    invoke-interface/range {v16 .. v16}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-interface {v12, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 421
    :cond_5
    invoke-interface {v3, v0}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_6

    invoke-interface/range {v16 .. v16}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-interface {v13, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_3

    .line 422
    :cond_6
    invoke-interface/range {v16 .. v16}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    invoke-interface {v13, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_3
    move-object/from16 v0, p3

    move-object/from16 v4, v17

    goto :goto_2

    :cond_7
    move-object/from16 v17, v4

    .line 424
    invoke-interface {v12}, Ljava/util/List;->isEmpty()Z

    move-result v0

    const/4 v4, 0x5

    if-nez v0, :cond_8

    invoke-interface {v12}, Ljava/util/List;->size()I

    move-result v0

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v14, "\u0416\u0434\u0451\u0442 \u0444\u0443\u043d\u043a\u0446\u0438\u0438 \u0434\u0432\u0438\u0436\u043a\u0430 \u043c\u043e\u0434\u043e\u0432 \u0434\u043b\u044f \u041f\u041a: "

    invoke-direct {v8, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 425
    invoke-static {v12, v4}, Lru/stalker/anomaly/ModCheck;->join(Ljava/util/List;I)Ljava/lang/String;

    move-result-object v8

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " \u2014 \u0432 \u043d\u0430\u0448\u0435\u043c \u0434\u0432\u0438\u0436\u043a\u0435 \u0438\u0445 \u043d\u0435\u0442. \u0427\u0430\u0441\u0442\u0438 \u043c\u043e\u0434\u0430, \u043a\u043e\u0442\u043e\u0440\u044b\u0435 \u0438\u0445 \u0432\u044b\u0437\u044b\u0432\u0430\u044e\u0442, \u0440\u0430\u0431\u043e\u0442\u0430\u0442\u044c \u043d\u0435 \u0431\u0443\u0434\u0443\u0442; \u0432 \u0445\u0443\u0434\u0448\u0435\u043c \u0441\u043b\u0443\u0447\u0430\u0435 \u0438\u0433\u0440\u0430 \u0432\u044b\u043b\u0435\u0442\u0438\u0442, \u043a\u043e\u0433\u0434\u0430 \u0434\u043e \u043d\u0438\u0445 \u0434\u043e\u0439\u0434\u0451\u0442 \u0434\u0435\u043b\u043e."

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const/4 v12, 0x2

    .line 424
    invoke-virtual {v2, v10, v12, v0, v8}, Lru/stalker/anomaly/ModCheck$BuildReport;->add(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 427
    :cond_8
    invoke-interface {v13}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_9

    invoke-interface {v13}, Ljava/util/List;->size()I

    move-result v0

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v12, "\u0412\u044b\u0437\u044b\u0432\u0430\u0435\u0442 \u0442\u043e, \u0447\u0435\u0433\u043e \u043d\u0435\u0442 \u0432 \u0438\u0433\u0440\u0435: "

    invoke-direct {v8, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 428
    invoke-static {v13, v4}, Lru/stalker/anomaly/ModCheck;->join(Ljava/util/List;I)Ljava/lang/String;

    move-result-object v8

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, ". \u0421\u043a\u043e\u0440\u0435\u0435 \u0432\u0441\u0435\u0433\u043e, \u043c\u043e\u0434 \u0440\u0430\u0441\u0441\u0447\u0438\u0442\u0430\u043d \u043d\u0430 \u0434\u0440\u0443\u0433\u0443\u044e \u0432\u0435\u0440\u0441\u0438\u044e \u0438\u0433\u0440\u044b \u0438\u043b\u0438 \u043d\u0430 \u0434\u0440\u0443\u0433\u043e\u0439 \u043c\u043e\u0434."

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    const/4 v12, 0x2

    .line 427
    invoke-virtual {v2, v10, v12, v0, v8}, Lru/stalker/anomaly/ModCheck$BuildReport;->add(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 429
    :cond_9
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 430
    iget-object v8, v15, Lru/stalker/anomaly/ModCheck$Report;->needsModules:Ljava/util/Map;

    invoke-interface {v8}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_a
    :goto_4
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_d

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/Map$Entry;

    .line 431
    invoke-interface {v12}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v13

    invoke-interface {v3, v13}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_a

    iget-object v13, v1, Lru/stalker/anomaly/ModCheck$Ref;->modules:Ljava/util/Map;

    invoke-interface {v12}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v14

    invoke-interface {v13, v14}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_b

    goto :goto_4

    .line 432
    :cond_b
    invoke-interface {v12}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    invoke-virtual {v13, v11}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v13

    if-eqz v13, :cond_c

    goto :goto_4

    .line 433
    :cond_c
    invoke-interface {v12}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    invoke-static {v12}, Lru/stalker/anomaly/ModCheck;->libName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    invoke-interface {v0, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_4

    .line 435
    :cond_d
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_e

    const/4 v8, 0x4

    .line 436
    invoke-static {v0, v8}, Lru/stalker/anomaly/ModCheck;->join(Ljava/util/List;I)Ljava/lang/String;

    move-result-object v0

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v12, "\u041c\u043e\u0434 \u043e\u0431\u0440\u0430\u0449\u0430\u0435\u0442\u0441\u044f \u043a "

    invoke-direct {v8, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ", \u0430 \u044d\u0442\u043e\u0433\u043e \u043d\u0435\u0442 \u043d\u0438 \u0432 \u0438\u0433\u0440\u0435, \u043d\u0438 \u0441\u0440\u0435\u0434\u0438 \u0432\u043a\u043b\u044e\u0447\u0451\u043d\u043d\u044b\u0445 \u043c\u043e\u0434\u043e\u0432. \u041f\u043e\u0441\u0442\u0430\u0432\u044c\u0442\u0435 \u043d\u0443\u0436\u043d\u044b\u0439 \u043c\u043e\u0434 \u0438\u043b\u0438 \u043f\u0440\u043e\u0432\u0435\u0440\u044c\u0442\u0435 \u043e\u043f\u0438\u0441\u0430\u043d\u0438\u0435 \u043c\u043e\u0434\u0430 \u2014 \u0442\u0430\u043c \u043e\u0431\u044b\u0447\u043d\u043e \u043d\u0430\u043f\u0438\u0441\u0430\u043d\u043e, \u0447\u0442\u043e \u0435\u043c\u0443 \u043d\u0443\u0436\u043d\u043e."

    invoke-virtual {v8, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 435
    const-string v8, "\u041d\u0435 \u0445\u0432\u0430\u0442\u0430\u0435\u0442 \u0434\u0440\u0443\u0433\u043e\u0433\u043e \u043c\u043e\u0434\u0430"

    const/4 v12, 0x2

    invoke-virtual {v2, v10, v12, v8, v0}, Lru/stalker/anomaly/ModCheck$BuildReport;->add(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 438
    :cond_e
    iget-boolean v0, v15, Lru/stalker/anomaly/ModCheck$Report;->usesMcm:Z

    if-eqz v0, :cond_f

    if-nez v9, :cond_f

    const-string v0, "\u041d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u2014 \u0447\u0435\u0440\u0435\u0437 MCM"

    const-string v8, "\u0423 \u043c\u043e\u0434\u0430 \u0435\u0441\u0442\u044c \u043c\u0435\u043d\u044e \u043d\u0430\u0441\u0442\u0440\u043e\u0435\u043a \u0434\u043b\u044f MCM. \u0411\u0435\u0437 MCM \u043e\u043d \u0440\u0430\u0431\u043e\u0442\u0430\u0435\u0442 \u0441\u043e \u0437\u043d\u0430\u0447\u0435\u043d\u0438\u044f\u043c\u0438 \u043f\u043e \u0443\u043c\u043e\u043b\u0447\u0430\u043d\u0438\u044e; \u0447\u0442\u043e\u0431\u044b \u043c\u0435\u043d\u044f\u0442\u044c \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438, \u043f\u043e\u0441\u0442\u0430\u0432\u044c\u0442\u0435 \u043c\u043e\u0434 MCM."

    const/4 v12, 0x0

    invoke-virtual {v2, v10, v12, v0, v8}, Lru/stalker/anomaly/ModCheck$BuildReport;->add(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 441
    :cond_f
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 442
    iget-object v8, v15, Lru/stalker/anomaly/ModCheck$Report;->callbacksUsed:Ljava/util/Map;

    invoke-interface {v8}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v8

    invoke-interface {v8}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v8

    :cond_10
    :goto_5
    invoke-interface {v8}, Ljava/util/Iterator;->hasNext()Z

    move-result v12

    if-eqz v12, :cond_11

    invoke-interface {v8}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/util/Map$Entry;

    invoke-interface {v12}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v13

    invoke-interface {v6, v13}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v13

    if-nez v13, :cond_10

    invoke-interface {v12}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v12

    check-cast v12, Ljava/lang/String;

    invoke-interface {v0, v12}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_5

    .line 443
    :cond_11
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_12

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v8

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "\u0416\u0434\u0451\u0442 \u0441\u043e\u0431\u044b\u0442\u0438\u044f \u0434\u0432\u0438\u0436\u043a\u0430 \u043c\u043e\u0434\u043e\u0432 \u0434\u043b\u044f \u041f\u041a: "

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    .line 444
    invoke-static {v0, v4}, Lru/stalker/anomaly/ModCheck;->join(Ljava/util/List;I)Ljava/lang/String;

    move-result-object v0

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u2014 \u043d\u0430\u0448 \u0434\u0432\u0438\u0436\u043e\u043a \u0438\u0445 \u043d\u0435 \u043f\u043e\u0441\u044b\u043b\u0430\u0435\u0442, \u044d\u0442\u0438 \u0447\u0430\u0441\u0442\u0438 \u043c\u043e\u0434\u0430 \u043d\u0435 \u0441\u0440\u0430\u0431\u043e\u0442\u0430\u044e\u0442."

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v12, 0x2

    .line 443
    invoke-virtual {v2, v10, v12, v8, v0}, Lru/stalker/anomaly/ModCheck$BuildReport;->add(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 445
    :cond_12
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    new-instance v8, Ljava/util/ArrayList;

    invoke-direct {v8}, Ljava/util/ArrayList;-><init>()V

    .line 446
    iget-object v12, v15, Lru/stalker/anomaly/ModCheck$Report;->missingSections:Ljava/util/Map;

    invoke-interface {v12}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v12

    invoke-interface {v12}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v12

    :cond_13
    :goto_6
    invoke-interface {v12}, Ljava/util/Iterator;->hasNext()Z

    move-result v13

    if-eqz v13, :cond_15

    invoke-interface {v12}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/util/Map$Entry;

    .line 447
    invoke-interface {v13}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Ljava/lang/String;

    const-string v15, "="

    invoke-virtual {v14, v15}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v14

    if-eqz v14, :cond_14

    invoke-interface {v13}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    const/4 v14, 0x1

    invoke-virtual {v13, v14}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v13

    invoke-interface {v8, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_6

    .line 448
    :cond_14
    invoke-interface {v13}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v14

    invoke-interface {v5, v14}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v14

    if-nez v14, :cond_13

    invoke-interface {v13}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v13

    check-cast v13, Ljava/lang/String;

    invoke-interface {v0, v13}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_6

    .line 450
    :cond_15
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_16

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v12

    new-instance v13, Ljava/lang/StringBuilder;

    const-string v14, "\u041f\u0440\u0430\u0432\u043a\u0438 \u0440\u0430\u0437\u0434\u0435\u043b\u043e\u0432, \u043a\u043e\u0442\u043e\u0440\u044b\u0445 \u043d\u0435\u0442: "

    invoke-direct {v13, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v12

    .line 451
    invoke-static {v0, v4}, Lru/stalker/anomaly/ModCheck;->join(Ljava/util/List;I)Ljava/lang/String;

    move-result-object v0

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u2014 \u043f\u0440\u0430\u0432\u043a\u0430 DLTX \u043d\u0435 \u043f\u0440\u0438\u043c\u0435\u043d\u0438\u0442\u0441\u044f (\u043e\u0431\u044b\u0447\u043d\u043e \u044d\u0442\u043e \u043f\u0440\u0430\u0432\u043a\u0438 \u0434\u043b\u044f \u0434\u0440\u0443\u0433\u043e\u0433\u043e \u043c\u043e\u0434\u0430, \u043a\u043e\u0442\u043e\u0440\u044b\u0439 \u043d\u0435 \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d)."

    invoke-virtual {v13, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const/4 v13, 0x0

    .line 450
    invoke-virtual {v2, v10, v13, v12, v0}, Lru/stalker/anomaly/ModCheck$BuildReport;->add(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    goto :goto_7

    :cond_16
    const/4 v13, 0x0

    .line 452
    :goto_7
    invoke-interface {v8}, Ljava/util/List;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_17

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v0

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v14, "\u0420\u0430\u0437\u0434\u0435\u043b \u043e\u0431\u044a\u044f\u0432\u043b\u0435\u043d \u0437\u0430\u043d\u043e\u0432\u043e \u0431\u0435\u0437 \u00ab!\u00bb: "

    invoke-direct {v12, v14}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 453
    invoke-static {v8, v4}, Lru/stalker/anomaly/ModCheck;->join(Ljava/util/List;I)Ljava/lang/String;

    move-result-object v4

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, ". \u041d\u0430 \u041f\u041a \u044d\u0442\u043e \u0432\u044b\u043b\u0435\u0442 \u043f\u0440\u0438 \u0437\u0430\u043f\u0443\u0441\u043a\u0435; \u0443 \u043d\u0430\u0441 \u0440\u0430\u0437\u0434\u0435\u043b \u0437\u0430\u043c\u0435\u043d\u0438\u0442\u0441\u044f \u0446\u0435\u043b\u0438\u043a\u043e\u043c \u2014 \u0437\u043d\u0430\u0447\u0435\u043d\u0438\u044f \u0438\u0433\u0440\u044b \u0432 \u043d\u0451\u043c \u043f\u0440\u043e\u043f\u0430\u0434\u0443\u0442."

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    const/4 v12, 0x2

    .line 452
    invoke-virtual {v2, v10, v12, v0, v4}, Lru/stalker/anomaly/ModCheck$BuildReport;->add(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    :cond_17
    move-object/from16 v0, p3

    move-object/from16 v4, v17

    goto/16 :goto_1

    :cond_18
    const/4 v13, 0x0

    .line 457
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    .line 458
    new-instance v1, Ljava/util/LinkedHashMap;

    invoke-direct {v1}, Ljava/util/LinkedHashMap;-><init>()V

    .line 459
    invoke-interface/range {p2 .. p2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_19
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_21

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lru/stalker/anomaly/ModLibrary$Mod;

    move-object/from16 v5, p1

    .line 460
    invoke-virtual {v5, v4}, Lru/stalker/anomaly/ModLibrary;->index(Lru/stalker/anomaly/ModLibrary$Mod;)Ljava/util/List;

    move-result-object v6

    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v6

    :cond_1a
    :goto_8
    invoke-interface {v6}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_19

    invoke-interface {v6}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lru/stalker/anomaly/ModLibrary$Entry;

    .line 461
    iget-object v7, v7, Lru/stalker/anomaly/ModLibrary$Entry;->path:Ljava/lang/String;

    const/16 v8, 0x2f

    .line 462
    invoke-virtual {v7, v8}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v8

    const/4 v14, 0x1

    add-int/2addr v8, v14

    invoke-virtual {v7, v8}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v8

    .line 463
    const-string v9, "mod_"

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_1a

    const-string v9, "modxml_"

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-eqz v8, :cond_1b

    goto :goto_8

    .line 464
    :cond_1b
    invoke-interface {v0, v7, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v8

    check-cast v8, Lru/stalker/anomaly/ModLibrary$Mod;

    if-eqz v8, :cond_1a

    if-ne v8, v4, :cond_1c

    goto :goto_8

    .line 466
    :cond_1c
    iget-object v9, v4, Lru/stalker/anomaly/ModLibrary$Mod;->id:Ljava/lang/String;

    iget-object v10, v8, Lru/stalker/anomaly/ModLibrary$Mod;->id:Ljava/lang/String;

    new-instance v11, Ljava/lang/StringBuilder;

    invoke-direct {v11}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v9, "\u0000"

    invoke-virtual {v11, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v11}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    .line 467
    invoke-interface {v1, v9}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lru/stalker/anomaly/ModCheck$Overlap;

    if-nez v10, :cond_1d

    .line 469
    new-instance v10, Lru/stalker/anomaly/ModCheck$Overlap;

    invoke-direct {v10}, Lru/stalker/anomaly/ModCheck$Overlap;-><init>()V

    .line 470
    iput-object v4, v10, Lru/stalker/anomaly/ModCheck$Overlap;->winner:Lru/stalker/anomaly/ModLibrary$Mod;

    .line 471
    iput-object v8, v10, Lru/stalker/anomaly/ModCheck$Overlap;->loser:Lru/stalker/anomaly/ModLibrary$Mod;

    .line 472
    invoke-interface {v1, v9, v10}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 474
    :cond_1d
    iget v8, v10, Lru/stalker/anomaly/ModCheck$Overlap;->files:I

    const/4 v14, 0x1

    add-int/2addr v8, v14

    iput v8, v10, Lru/stalker/anomaly/ModCheck$Overlap;->files:I

    .line 475
    const-string v8, ".script"

    invoke-virtual {v7, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v9

    const-string v11, "configs/"

    if-eqz v9, :cond_1e

    iget v9, v10, Lru/stalker/anomaly/ModCheck$Overlap;->scripts:I

    add-int/2addr v9, v14

    iput v9, v10, Lru/stalker/anomaly/ModCheck$Overlap;->scripts:I

    goto :goto_9

    .line 476
    :cond_1e
    invoke-virtual {v7, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_1f

    iget v9, v10, Lru/stalker/anomaly/ModCheck$Overlap;->configs:I

    add-int/2addr v9, v14

    iput v9, v10, Lru/stalker/anomaly/ModCheck$Overlap;->configs:I

    .line 477
    :cond_1f
    :goto_9
    iget-object v9, v10, Lru/stalker/anomaly/ModCheck$Overlap;->sample:Ljava/util/List;

    invoke-interface {v9}, Ljava/util/List;->size()I

    move-result v9

    const/16 v12, 0x8

    if-ge v9, v12, :cond_1a

    invoke-virtual {v7, v8}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_20

    invoke-virtual {v7, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_20

    iget-object v8, v10, Lru/stalker/anomaly/ModCheck$Overlap;->sample:Ljava/util/List;

    invoke-interface {v8}, Ljava/util/List;->size()I

    move-result v8

    const/4 v9, 0x3

    if-ge v8, v9, :cond_1a

    :cond_20
    iget-object v8, v10, Lru/stalker/anomaly/ModCheck$Overlap;->sample:Ljava/util/List;

    invoke-interface {v8, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_8

    .line 480
    :cond_21
    iget-object v0, v2, Lru/stalker/anomaly/ModCheck$BuildReport;->overlaps:Ljava/util/List;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v0, v1}, Ljava/util/List;->addAll(Ljava/util/Collection;)Z

    .line 481
    iget-object v0, v2, Lru/stalker/anomaly/ModCheck$BuildReport;->overlaps:Ljava/util/List;

    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :goto_a
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_27

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/anomaly/ModCheck$Overlap;

    .line 482
    iget v3, v1, Lru/stalker/anomaly/ModCheck$Overlap;->scripts:I

    if-lez v3, :cond_22

    const/4 v4, 0x2

    goto :goto_b

    :cond_22
    iget v3, v1, Lru/stalker/anomaly/ModCheck$Overlap;->configs:I

    move v4, v13

    .line 483
    :goto_b
    iget v3, v1, Lru/stalker/anomaly/ModCheck$Overlap;->scripts:I

    const-string v5, " "

    if-lez v3, :cond_23

    iget v3, v1, Lru/stalker/anomaly/ModCheck$Overlap;->scripts:I

    iget v6, v1, Lru/stalker/anomaly/ModCheck$Overlap;->scripts:I

    int-to-long v6, v6

    const-string v8, "\u0441\u0446\u0435\u043d\u0430\u0440\u0438\u044f"

    const-string v9, "\u0441\u0446\u0435\u043d\u0430\u0440\u0438\u0435\u0432"

    const-string v10, "\u0441\u0446\u0435\u043d\u0430\u0440\u0438\u0439"

    invoke-static {v6, v7, v10, v8, v9}, Lru/stalker/anomaly/ShopPage;->plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_c

    .line 484
    :cond_23
    iget v3, v1, Lru/stalker/anomaly/ModCheck$Overlap;->configs:I

    if-lez v3, :cond_24

    iget v3, v1, Lru/stalker/anomaly/ModCheck$Overlap;->configs:I

    iget v6, v1, Lru/stalker/anomaly/ModCheck$Overlap;->configs:I

    int-to-long v6, v6

    const-string v8, "\u0444\u0430\u0439\u043b\u0430 \u043d\u0430\u0441\u0442\u0440\u043e\u0435\u043a"

    const-string v9, "\u0444\u0430\u0439\u043b\u043e\u0432 \u043d\u0430\u0441\u0442\u0440\u043e\u0435\u043a"

    const-string v10, "\u0444\u0430\u0439\u043b \u043d\u0430\u0441\u0442\u0440\u043e\u0435\u043a"

    invoke-static {v6, v7, v10, v8, v9}, Lru/stalker/anomaly/ShopPage;->plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    goto :goto_c

    .line 485
    :cond_24
    iget v3, v1, Lru/stalker/anomaly/ModCheck$Overlap;->files:I

    iget v6, v1, Lru/stalker/anomaly/ModCheck$Overlap;->files:I

    int-to-long v6, v6

    const-string v8, "\u0444\u0430\u0439\u043b\u0430"

    const-string v9, "\u0444\u0430\u0439\u043b\u043e\u0432"

    const-string v10, "\u0444\u0430\u0439\u043b"

    invoke-static {v6, v7, v10, v8, v9}, Lru/stalker/anomaly/ShopPage;->plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 486
    :goto_c
    iget-object v5, v1, Lru/stalker/anomaly/ModCheck$Overlap;->winner:Lru/stalker/anomaly/ModLibrary$Mod;

    invoke-virtual {v5}, Lru/stalker/anomaly/ModLibrary$Mod;->name()Ljava/lang/String;

    move-result-object v5

    iget-object v6, v1, Lru/stalker/anomaly/ModCheck$Overlap;->loser:Lru/stalker/anomaly/ModLibrary$Mod;

    invoke-virtual {v6}, Lru/stalker/anomaly/ModLibrary$Mod;->name()Ljava/lang/String;

    move-result-object v6

    new-instance v7, Ljava/lang/StringBuilder;

    const-string v8, "\u00ab"

    invoke-direct {v7, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "\u00bb \u043f\u0435\u0440\u0435\u043a\u0440\u044b\u0432\u0430\u0435\u0442 \u00ab"

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v5, "\u00bb: "

    invoke-virtual {v7, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    .line 487
    iget v7, v1, Lru/stalker/anomaly/ModCheck$Overlap;->scripts:I

    if-lez v7, :cond_25

    const-string v7, "\u041e\u0434\u0438\u043d\u0430\u043a\u043e\u0432\u044b\u0435 \u0441\u0446\u0435\u043d\u0430\u0440\u0438\u0438: \u0440\u0430\u0431\u043e\u0442\u0430\u0435\u0442 \u0432\u0435\u0440\u0441\u0438\u044f \u043c\u043e\u0434\u0430 \u043d\u0438\u0436\u0435 \u0432 \u0441\u043f\u0438\u0441\u043a\u0435, \u043f\u0440\u0430\u0432\u043a\u0438 \u0432\u0442\u043e\u0440\u043e\u0433\u043e \u0432 \u043d\u0438\u0445 \u043f\u0440\u043e\u043f\u0430\u0434\u0443\u0442. "

    goto :goto_d

    :cond_25
    const-string v7, "\u041e\u0434\u0438\u043d\u0430\u043a\u043e\u0432\u044b\u0435 \u0444\u0430\u0439\u043b\u044b: \u0440\u0430\u0431\u043e\u0442\u0430\u0435\u0442 \u0432\u0435\u0440\u0441\u0438\u044f \u043c\u043e\u0434\u0430 \u043d\u0438\u0436\u0435 \u0432 \u0441\u043f\u0438\u0441\u043a\u0435. "

    :goto_d
    iget-object v8, v1, Lru/stalker/anomaly/ModCheck$Overlap;->sample:Ljava/util/List;

    const/4 v9, 0x4

    .line 488
    invoke-static {v8, v9}, Lru/stalker/anomaly/ModCheck;->join(Ljava/util/List;I)Ljava/lang/String;

    move-result-object v8

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "\u041d\u0430\u043f\u0440\u0438\u043c\u0435\u0440: "

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "."

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    .line 489
    iget-object v8, v1, Lru/stalker/anomaly/ModCheck$Overlap;->winner:Lru/stalker/anomaly/ModLibrary$Mod;

    iget-object v8, v8, Lru/stalker/anomaly/ModLibrary$Mod;->id:Ljava/lang/String;

    invoke-virtual {v2, v8, v4, v6, v7}, Lru/stalker/anomaly/ModCheck$BuildReport;->add(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    .line 490
    iget-object v6, v1, Lru/stalker/anomaly/ModCheck$Overlap;->loser:Lru/stalker/anomaly/ModLibrary$Mod;

    iget-object v6, v6, Lru/stalker/anomaly/ModLibrary$Mod;->id:Ljava/lang/String;

    iget-object v1, v1, Lru/stalker/anomaly/ModCheck$Overlap;->winner:Lru/stalker/anomaly/ModLibrary$Mod;

    invoke-virtual {v1}, Lru/stalker/anomaly/ModLibrary$Mod;->name()Ljava/lang/String;

    move-result-object v1

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v10, "\u041f\u0435\u0440\u0435\u043a\u0440\u044b\u0442 \u043c\u043e\u0434\u043e\u043c \u00ab"

    invoke-direct {v8, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v2, v6, v4, v1, v7}, Lru/stalker/anomaly/ModCheck$BuildReport;->add(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V

    const/4 v12, 0x2

    if-ne v4, v12, :cond_26

    .line 491
    iget v1, v2, Lru/stalker/anomaly/ModCheck$BuildReport;->warnings:I

    const/4 v14, 0x1

    sub-int/2addr v1, v14

    iput v1, v2, Lru/stalker/anomaly/ModCheck$BuildReport;->warnings:I

    goto/16 :goto_a

    :cond_26
    const/4 v14, 0x1

    goto/16 :goto_a

    :cond_27
    return-object v2
.end method

.method static check(Landroid/content/Context;Lru/stalker/anomaly/ModCheck$Files;)Lru/stalker/anomaly/ModCheck$Report;
    .locals 27

    move-object/from16 v0, p1

    .line 147
    invoke-static/range {p0 .. p0}, Lru/stalker/anomaly/ModCheck;->ref(Landroid/content/Context;)Lru/stalker/anomaly/ModCheck$Ref;

    move-result-object v1

    .line 148
    new-instance v2, Lru/stalker/anomaly/ModCheck$Report;

    invoke-direct {v2}, Lru/stalker/anomaly/ModCheck$Report;-><init>()V

    .line 149
    invoke-interface {v0}, Lru/stalker/anomaly/ModCheck$Files;->paths()Ljava/util/List;

    move-result-object v3

    .line 150
    invoke-interface {v3}, Ljava/util/List;->size()I

    move-result v4

    iput v4, v2, Lru/stalker/anomaly/ModCheck$Report;->total:I

    .line 152
    new-instance v4, Ljava/util/ArrayList;

    invoke-direct {v4}, Ljava/util/ArrayList;-><init>()V

    .line 155
    new-instance v5, Ljava/util/ArrayList;

    invoke-direct {v5}, Ljava/util/ArrayList;-><init>()V

    new-instance v6, Ljava/util/ArrayList;

    invoke-direct {v6}, Ljava/util/ArrayList;-><init>()V

    .line 156
    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    const-wide/16 v8, 0x0

    move-object/from16 v16, v3

    move-wide/from16 v17, v8

    const/4 v3, 0x0

    const/4 v7, 0x0

    const/4 v8, 0x0

    const/4 v9, 0x0

    const/4 v10, 0x0

    const/4 v11, 0x0

    const/4 v12, 0x0

    const/4 v13, 0x0

    const/4 v14, 0x0

    const/4 v15, 0x0

    const/16 v19, 0x0

    :goto_0
    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->hasNext()Z

    move-result v20

    move/from16 v21, v9

    const-string v9, "mod_"

    move/from16 v22, v10

    if-eqz v20, :cond_1d

    invoke-interface/range {v16 .. v16}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v20

    const/16 v23, 0x1

    move-object/from16 v10, v20

    check-cast v10, Ljava/lang/String;

    .line 157
    invoke-interface {v0, v10}, Lru/stalker/anomaly/ModCheck$Files;->size(Ljava/lang/String;)J

    move-result-wide v24

    move/from16 v20, v11

    move/from16 v26, v12

    .line 158
    iget-wide v11, v2, Lru/stalker/anomaly/ModCheck$Report;->bytes:J

    add-long v11, v11, v24

    iput-wide v11, v2, Lru/stalker/anomaly/ModCheck$Report;->bytes:J

    .line 159
    const-string v11, "@db/"

    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_0

    iget v9, v2, Lru/stalker/anomaly/ModCheck$Report;->textures:I

    add-int/lit8 v9, v9, 0x1

    iput v9, v2, Lru/stalker/anomaly/ModCheck$Report;->textures:I

    goto :goto_1

    .line 160
    :cond_0
    const-string v11, "shaders/"

    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_1

    iget v9, v2, Lru/stalker/anomaly/ModCheck$Report;->shaders:I

    add-int/lit8 v9, v9, 0x1

    iput v9, v2, Lru/stalker/anomaly/ModCheck$Report;->shaders:I

    goto :goto_1

    .line 161
    :cond_1
    const-string v11, "textures/"

    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_2

    iget v9, v2, Lru/stalker/anomaly/ModCheck$Report;->textures:I

    add-int/lit8 v9, v9, 0x1

    iput v9, v2, Lru/stalker/anomaly/ModCheck$Report;->textures:I

    add-long v17, v17, v24

    const-string v9, "textures/ui/"

    invoke-virtual {v10, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_5

    move/from16 v11, v20

    move/from16 v9, v21

    move/from16 v10, v22

    move/from16 v12, v23

    goto :goto_0

    .line 162
    :cond_2
    const-string v11, "meshes/"

    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_4

    .line 163
    iget v9, v2, Lru/stalker/anomaly/ModCheck$Report;->models:I

    add-int/lit8 v9, v9, 0x1

    iput v9, v2, Lru/stalker/anomaly/ModCheck$Report;->models:I

    .line 164
    const-string v9, "/weapons/"

    invoke-virtual {v10, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-nez v9, :cond_3

    const-string v9, "wpn_"

    invoke-virtual {v10, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_5

    :cond_3
    move/from16 v11, v20

    move/from16 v9, v21

    move/from16 v10, v23

    goto :goto_2

    .line 167
    :cond_4
    const-string v11, "sounds/"

    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_6

    iget v9, v2, Lru/stalker/anomaly/ModCheck$Report;->sounds:I

    add-int/lit8 v9, v9, 0x1

    iput v9, v2, Lru/stalker/anomaly/ModCheck$Report;->sounds:I

    :cond_5
    :goto_1
    move/from16 v11, v20

    move/from16 v9, v21

    move/from16 v10, v22

    :goto_2
    move/from16 v12, v26

    goto/16 :goto_0

    .line 168
    :cond_6
    const-string v11, "anims/"

    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_7

    move/from16 v9, v21

    move/from16 v10, v22

    move/from16 v11, v23

    goto :goto_2

    .line 169
    :cond_7
    const-string v11, "levels/"

    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_1c

    const-string v11, "spawns/"

    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_8

    goto/16 :goto_a

    .line 170
    :cond_8
    const-string v11, "bin/"

    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_1b

    const-string v11, ".dll"

    invoke-virtual {v10, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_1b

    const-string v11, ".exe"

    invoke-virtual {v10, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_9

    goto/16 :goto_9

    .line 171
    :cond_9
    const-string v11, "scripts/"

    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_f

    const-string v11, ".script"

    invoke-virtual {v10, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_f

    .line 172
    iget v9, v2, Lru/stalker/anomaly/ModCheck$Report;->scripts:I

    add-int/lit8 v9, v9, 0x1

    iput v9, v2, Lru/stalker/anomaly/ModCheck$Report;->scripts:I

    .line 173
    invoke-virtual {v10}, Ljava/lang/String;->length()I

    move-result v9

    add-int/lit8 v9, v9, -0x7

    const/16 v11, 0x8

    invoke-virtual {v10, v11, v9}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v9

    const/16 v11, 0x2f

    .line 174
    invoke-virtual {v9, v11}, Ljava/lang/String;->indexOf(I)I

    move-result v11

    if-gez v11, :cond_a

    iget-object v11, v2, Lru/stalker/anomaly/ModCheck$Report;->provides:Ljava/util/Set;

    invoke-interface {v11, v9}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    .line 175
    :cond_a
    const-string v11, "modxml_"

    invoke-virtual {v9, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_b

    iget v11, v2, Lru/stalker/anomaly/ModCheck$Report;->dxml:I

    add-int/lit8 v11, v11, 0x1

    iput v11, v2, Lru/stalker/anomaly/ModCheck$Report;->dxml:I

    .line 176
    :cond_b
    const-string v11, "_mcm"

    invoke-virtual {v9, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v11

    if-nez v11, :cond_c

    const-string v11, "mcm"

    invoke-virtual {v9, v11}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v11

    if-eqz v11, :cond_d

    :cond_c
    move/from16 v15, v23

    .line 177
    :cond_d
    iget-object v11, v1, Lru/stalker/anomaly/ModCheck$Ref;->files:Ljava/util/Set;

    invoke-interface {v11, v10}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v11

    if-eqz v11, :cond_e

    add-int/lit8 v8, v8, 0x1

    invoke-interface {v4, v9}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 178
    :cond_e
    invoke-interface {v5, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto/16 :goto_1

    .line 181
    :cond_f
    const-string v11, "configs/"

    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_1a

    .line 182
    const-string v11, ".ltx"

    invoke-virtual {v10, v11}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v11

    if-eqz v11, :cond_14

    .line 183
    iget v11, v2, Lru/stalker/anomaly/ModCheck$Report;->configs:I

    add-int/lit8 v11, v11, 0x1

    iput v11, v2, Lru/stalker/anomaly/ModCheck$Report;->configs:I

    const/16 v11, 0x2f

    .line 184
    invoke-virtual {v10, v11}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v11

    add-int/lit8 v11, v11, 0x1

    invoke-virtual {v10, v11}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v11

    .line 185
    invoke-virtual {v11, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_10

    iget v9, v2, Lru/stalker/anomaly/ModCheck$Report;->dltx:I

    add-int/lit8 v9, v9, 0x1

    iput v9, v2, Lru/stalker/anomaly/ModCheck$Report;->dltx:I

    goto :goto_3

    .line 186
    :cond_10
    iget-object v9, v1, Lru/stalker/anomaly/ModCheck$Ref;->files:Ljava/util/Set;

    invoke-interface {v9, v10}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_11

    add-int/lit8 v3, v3, 0x1

    .line 187
    :cond_11
    :goto_3
    const-string v9, "configs/items/weapons/"

    invoke-virtual {v10, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_12

    const-string v9, "w_"

    invoke-virtual {v11, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-nez v9, :cond_12

    const-string v9, "weapon"

    invoke-virtual {v11, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v9

    if-eqz v9, :cond_13

    :cond_12
    move/from16 v22, v23

    .line 188
    :cond_13
    invoke-interface {v6, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_7

    .line 189
    :cond_14
    const-string v9, ".xml"

    invoke-virtual {v10, v9}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_1a

    .line 190
    iget v9, v2, Lru/stalker/anomaly/ModCheck$Report;->xmls:I

    add-int/lit8 v9, v9, 0x1

    iput v9, v2, Lru/stalker/anomaly/ModCheck$Report;->xmls:I

    .line 191
    const-string v9, "configs/ui/"

    invoke-virtual {v10, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_15

    move/from16 v12, v23

    goto :goto_4

    :cond_15
    move/from16 v12, v26

    .line 192
    :goto_4
    const-string v9, "configs/text/"

    invoke-virtual {v10, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_17

    .line 194
    const-string v9, "configs/text/rus/"

    invoke-virtual {v10, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v9

    if-eqz v9, :cond_16

    move/from16 v9, v23

    goto :goto_5

    :cond_16
    move/from16 v9, v21

    .line 195
    :goto_5
    const-string v11, "configs/text/eng/"

    invoke-virtual {v10, v11}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v11

    move/from16 v13, v23

    if-eqz v11, :cond_18

    move/from16 v19, v13

    goto :goto_6

    :cond_17
    move/from16 v9, v21

    .line 197
    :cond_18
    :goto_6
    iget-object v11, v1, Lru/stalker/anomaly/ModCheck$Ref;->files:Ljava/util/Set;

    invoke-interface {v11, v10}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_19

    add-int/lit8 v3, v3, 0x1

    :cond_19
    move/from16 v10, v22

    goto :goto_8

    :cond_1a
    :goto_7
    move/from16 v9, v21

    move/from16 v10, v22

    move/from16 v12, v26

    :goto_8
    move/from16 v11, v20

    goto/16 :goto_0

    :cond_1b
    :goto_9
    add-int/lit8 v7, v7, 0x1

    goto/16 :goto_1

    :cond_1c
    :goto_a
    add-int/lit8 v14, v14, 0x1

    goto/16 :goto_1

    :cond_1d
    move/from16 v20, v11

    move/from16 v26, v12

    const/16 v23, 0x1

    if-eqz v22, :cond_1e

    .line 203
    iget-object v10, v2, Lru/stalker/anomaly/ModCheck$Report;->tags:Ljava/util/List;

    const-string v11, "\u041e\u0440\u0443\u0436\u0438\u0435"

    invoke-interface {v10, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 204
    :cond_1e
    iget v10, v2, Lru/stalker/anomaly/ModCheck$Report;->models:I

    if-lez v10, :cond_1f

    iget-object v10, v2, Lru/stalker/anomaly/ModCheck$Report;->tags:Ljava/util/List;

    const-string v11, "\u041c\u043e\u0434\u0435\u043b\u0438"

    invoke-interface {v10, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 205
    :cond_1f
    iget v10, v2, Lru/stalker/anomaly/ModCheck$Report;->textures:I

    if-lez v10, :cond_20

    iget-object v10, v2, Lru/stalker/anomaly/ModCheck$Report;->tags:Ljava/util/List;

    const-string v11, "\u0422\u0435\u043a\u0441\u0442\u0443\u0440\u044b"

    invoke-interface {v10, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 206
    :cond_20
    iget v10, v2, Lru/stalker/anomaly/ModCheck$Report;->sounds:I

    if-lez v10, :cond_21

    iget-object v10, v2, Lru/stalker/anomaly/ModCheck$Report;->tags:Ljava/util/List;

    const-string v11, "\u0417\u0432\u0443\u043a"

    invoke-interface {v10, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_21
    if-eqz v20, :cond_22

    .line 207
    iget-object v10, v2, Lru/stalker/anomaly/ModCheck$Report;->tags:Ljava/util/List;

    const-string v11, "\u0410\u043d\u0438\u043c\u0430\u0446\u0438\u0438"

    invoke-interface {v10, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 208
    :cond_22
    iget v10, v2, Lru/stalker/anomaly/ModCheck$Report;->scripts:I

    if-lez v10, :cond_23

    iget-object v10, v2, Lru/stalker/anomaly/ModCheck$Report;->tags:Ljava/util/List;

    const-string v11, "\u0421\u0446\u0435\u043d\u0430\u0440\u0438\u0438"

    invoke-interface {v10, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_23
    if-eqz v26, :cond_24

    .line 209
    iget-object v10, v2, Lru/stalker/anomaly/ModCheck$Report;->tags:Ljava/util/List;

    const-string v11, "\u0418\u043d\u0442\u0435\u0440\u0444\u0435\u0439\u0441"

    invoke-interface {v10, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_24
    if-eqz v13, :cond_25

    .line 210
    iget-object v10, v2, Lru/stalker/anomaly/ModCheck$Report;->tags:Ljava/util/List;

    const-string v11, "\u0422\u0435\u043a\u0441\u0442\u044b"

    invoke-interface {v10, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 211
    :cond_25
    iget v10, v2, Lru/stalker/anomaly/ModCheck$Report;->dltx:I

    if-lez v10, :cond_26

    iget-object v10, v2, Lru/stalker/anomaly/ModCheck$Report;->tags:Ljava/util/List;

    const-string v11, "DLTX"

    invoke-interface {v10, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 212
    :cond_26
    iget v10, v2, Lru/stalker/anomaly/ModCheck$Report;->dxml:I

    if-lez v10, :cond_27

    iget-object v10, v2, Lru/stalker/anomaly/ModCheck$Report;->tags:Ljava/util/List;

    const-string v11, "DXML"

    invoke-interface {v10, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_27
    if-eqz v15, :cond_28

    .line 213
    iget-object v10, v2, Lru/stalker/anomaly/ModCheck$Report;->tags:Ljava/util/List;

    const-string v11, "MCM"

    invoke-interface {v10, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 214
    :cond_28
    iget v10, v2, Lru/stalker/anomaly/ModCheck$Report;->shaders:I

    if-lez v10, :cond_29

    iget-object v10, v2, Lru/stalker/anomaly/ModCheck$Report;->tags:Ljava/util/List;

    const-string v11, "\u0428\u0435\u0439\u0434\u0435\u0440\u044b \u041f\u041a"

    invoke-interface {v10, v11}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 216
    :cond_29
    iget v10, v2, Lru/stalker/anomaly/ModCheck$Report;->total:I

    iget v11, v2, Lru/stalker/anomaly/ModCheck$Report;->shaders:I

    sub-int/2addr v10, v11

    sub-int/2addr v10, v7

    .line 217
    iget v11, v2, Lru/stalker/anomaly/ModCheck$Report;->total:I

    if-eqz v11, :cond_55

    if-gtz v10, :cond_2a

    goto/16 :goto_1e

    .line 224
    :cond_2a
    iget v10, v2, Lru/stalker/anomaly/ModCheck$Report;->shaders:I

    const-string v11, ")"

    if-lez v10, :cond_2b

    .line 225
    iget v10, v2, Lru/stalker/anomaly/ModCheck$Report;->shaders:I

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v15, "\u0428\u0435\u0439\u0434\u0435\u0440\u044b \u0434\u043b\u044f \u041f\u041a \u043d\u0435 \u043f\u0440\u0438\u043c\u0435\u043d\u044f\u0442\u0441\u044f ("

    invoke-direct {v12, v15}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v10}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    const-string v12, "\u0413\u0440\u0430\u0444\u0438\u0447\u0435\u0441\u043a\u0438\u0435 \u044d\u0444\u0444\u0435\u043a\u0442\u044b \u043c\u043e\u0434\u0430 \u0441\u0434\u0435\u043b\u0430\u043d\u044b \u0434\u043b\u044f \u0414\u0438\u0440\u0435\u043a\u0442\u0418\u043a\u0441, \u0443 \u043d\u0430\u0441 \u0441\u0432\u043e\u044f \u0433\u0440\u0430\u0444\u0438\u043a\u0430 \u043d\u0430 \u041e\u043f\u0435\u043d\u0413\u041b. \u0412\u0441\u0451 \u043e\u0441\u0442\u0430\u043b\u044c\u043d\u043e\u0435 \u0432 \u043c\u043e\u0434\u0435 \u0440\u0430\u0431\u043e\u0442\u0430\u0435\u0442, \u0430 \u044d\u0444\u0444\u0435\u043a\u0442\u044b (\u0441\u0432\u0435\u0442, \u043d\u043e\u0447\u043d\u043e\u0435 \u0432\u0438\u0434\u0435\u043d\u0438\u0435, \u043f\u043e\u0441\u0442\u043e\u0431\u0440\u0430\u0431\u043e\u0442\u043a\u0430) \u043e\u0441\u0442\u0430\u043d\u0443\u0442\u0441\u044f \u043a\u0430\u043a \u0432 \u0438\u0433\u0440\u0435."

    const/4 v15, 0x2

    invoke-virtual {v2, v15, v10, v12}, Lru/stalker/anomaly/ModCheck$Report;->add(ILjava/lang/String;Ljava/lang/String;)V

    .line 228
    invoke-virtual {v2, v15}, Lru/stalker/anomaly/ModCheck$Report;->worst(I)V

    goto :goto_b

    :cond_2b
    const/4 v15, 0x2

    :goto_b
    if-lez v7, :cond_2c

    .line 231
    new-instance v10, Ljava/lang/StringBuilder;

    const-string v12, "\u0424\u0430\u0439\u043b\u044b \u0434\u0432\u0438\u0436\u043a\u0430 \u0434\u043b\u044f \u041f\u041a \u043f\u0440\u043e\u043f\u0443\u0449\u0435\u043d\u044b ("

    invoke-direct {v10, v12}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v10, "exe \u0438 dll \u0440\u0430\u0431\u043e\u0442\u0430\u044e\u0442 \u0442\u043e\u043b\u044c\u043a\u043e \u043d\u0430 \u0412\u0438\u043d\u0434\u043e\u0443\u0441. \u041d\u0443\u0436\u043d\u044b\u0435 \u043c\u043e\u0434\u0430\u043c \u0432\u043e\u0437\u043c\u043e\u0436\u043d\u043e\u0441\u0442\u0438 \u0434\u0432\u0438\u0436\u043a\u0430 \u043c\u043e\u0434\u043e\u0432 \u0434\u043b\u044f \u041f\u041a (DLTX, DXML, \u043e\u0440\u0443\u0436\u0435\u0439\u043d\u044b\u0435 \u0430\u043d\u0438\u043c\u0430\u0446\u0438\u0438) \u0432\u0441\u0442\u0440\u043e\u0435\u043d\u044b \u0432 \u043d\u0430\u0448 \u0434\u0432\u0438\u0436\u043e\u043a."

    invoke-virtual {v2, v15, v7, v10}, Lru/stalker/anomaly/ModCheck$Report;->add(ILjava/lang/String;Ljava/lang/String;)V

    :cond_2c
    if-lez v14, :cond_2d

    move/from16 v7, v23

    .line 236
    iput-boolean v7, v2, Lru/stalker/anomaly/ModCheck$Report;->newGameOnly:Z

    .line 237
    const-string v7, "\u041c\u0435\u043d\u044f\u0435\u0442 \u043a\u0430\u0440\u0442\u044b \u0438\u043b\u0438 \u0441\u043f\u0430\u0432\u043d \u2014 \u043d\u0443\u0436\u043d\u0430 \u043d\u043e\u0432\u0430\u044f \u0438\u0433\u0440\u0430"

    const-string v10, "\u0412 \u043c\u043e\u0434\u0435 \u0435\u0441\u0442\u044c levels/ \u0438\u043b\u0438 spawns/. \u0421\u043e \u0441\u0442\u0430\u0440\u044b\u043c\u0438 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f\u043c\u0438 \u0442\u0430\u043a\u0438\u0435 \u0438\u0437\u043c\u0435\u043d\u0435\u043d\u0438\u044f \u043d\u0435 \u043f\u043e\u044f\u0432\u044f\u0442\u0441\u044f \u0438\u043b\u0438 \u0441\u043b\u043e\u043c\u0430\u044e\u0442 \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0443."

    invoke-virtual {v2, v15, v7, v10}, Lru/stalker/anomaly/ModCheck$Report;->add(ILjava/lang/String;Ljava/lang/String;)V

    .line 240
    :cond_2d
    iget v7, v2, Lru/stalker/anomaly/ModCheck$Report;->dltx:I

    if-lez v7, :cond_2e

    iget v7, v2, Lru/stalker/anomaly/ModCheck$Report;->dltx:I

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "\u041f\u0440\u0430\u0432\u043a\u0438 \u043d\u0430\u0441\u0442\u0440\u043e\u0435\u043a DLTX: "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v10, "\u041f\u043e\u0434\u0434\u0435\u0440\u0436\u0438\u0432\u0430\u044e\u0442\u0441\u044f \u043d\u0430\u0448\u0438\u043c \u0434\u0432\u0438\u0436\u043a\u043e\u043c: \u043f\u0440\u0430\u0432\u043a\u0438 \u043d\u0430\u043a\u043b\u0430\u0434\u044b\u0432\u0430\u044e\u0442\u0441\u044f \u043d\u0430 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438 \u0438\u0433\u0440\u044b \u0438 \u0434\u0440\u0443\u0433\u0438\u0445 \u043c\u043e\u0434\u043e\u0432, \u043d\u0435 \u0437\u0430\u043c\u0435\u043d\u044f\u044f \u0438\u0445."

    const/4 v11, 0x1

    invoke-virtual {v2, v11, v7, v10}, Lru/stalker/anomaly/ModCheck$Report;->add(ILjava/lang/String;Ljava/lang/String;)V

    .line 241
    :cond_2e
    iget v7, v2, Lru/stalker/anomaly/ModCheck$Report;->dxml:I

    if-lez v7, :cond_2f

    iget v7, v2, Lru/stalker/anomaly/ModCheck$Report;->dxml:I

    new-instance v10, Ljava/lang/StringBuilder;

    const-string v11, "\u041f\u0440\u0430\u0432\u043a\u0438 \u0438\u043d\u0442\u0435\u0440\u0444\u0435\u0439\u0441\u0430 DXML: "

    invoke-direct {v10, v11}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v10, v7}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const-string v10, "\u041f\u043e\u0434\u0434\u0435\u0440\u0436\u0438\u0432\u0430\u044e\u0442\u0441\u044f: \u043d\u0430\u0448 \u0434\u0432\u0438\u0436\u043e\u043a \u043e\u0442\u0434\u0430\u0451\u0442 \u0444\u0430\u0439\u043b\u044b \u0438\u043d\u0442\u0435\u0440\u0444\u0435\u0439\u0441\u0430 \u0438 \u0442\u0435\u043a\u0441\u0442\u043e\u0432 \u0441\u0446\u0435\u043d\u0430\u0440\u0438\u044f\u043c \u043c\u043e\u0434\u0430."

    const/4 v11, 0x1

    invoke-virtual {v2, v11, v7, v10}, Lru/stalker/anomaly/ModCheck$Report;->add(ILjava/lang/String;Ljava/lang/String;)V

    :cond_2f
    if-lez v3, :cond_30

    .line 242
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v10, "\u0417\u0430\u043c\u0435\u043d\u044f\u0435\u0442 \u0444\u0430\u0439\u043b\u044b \u043d\u0430\u0441\u0442\u0440\u043e\u0435\u043a \u0438\u0433\u0440\u044b: "

    invoke-direct {v7, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v7, "\u0424\u0430\u0439\u043b\u044b \u0437\u0430\u043c\u0435\u043d\u044f\u044e\u0442\u0441\u044f \u0446\u0435\u043b\u0438\u043a\u043e\u043c. \u0415\u0441\u043b\u0438 \u0434\u0440\u0443\u0433\u043e\u0439 \u043c\u043e\u0434 \u0437\u0430\u043c\u0435\u043d\u044f\u0435\u0442 \u0442\u0435 \u0436\u0435 \u0444\u0430\u0439\u043b\u044b, \u0440\u0430\u0431\u043e\u0442\u0430\u0435\u0442 \u0432\u0435\u0440\u0441\u0438\u044f \u043c\u043e\u0434\u0430, \u043a\u043e\u0442\u043e\u0440\u044b\u0439 \u043d\u0438\u0436\u0435 \u0432 \u0441\u043f\u0438\u0441\u043a\u0435."

    const/4 v10, 0x0

    invoke-virtual {v2, v10, v3, v7}, Lru/stalker/anomaly/ModCheck$Report;->add(ILjava/lang/String;Ljava/lang/String;)V

    :cond_30
    if-lez v8, :cond_32

    const/4 v3, 0x3

    if-le v8, v3, :cond_31

    const/4 v3, 0x2

    goto :goto_c

    :cond_31
    const/4 v3, 0x0

    .line 245
    :goto_c
    new-instance v7, Ljava/lang/StringBuilder;

    const-string v10, "\u0417\u0430\u043c\u0435\u043d\u044f\u0435\u0442 \u0441\u0446\u0435\u043d\u0430\u0440\u0438\u0438 \u0438\u0433\u0440\u044b: "

    invoke-direct {v7, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v7, v8}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    const/4 v8, 0x6

    .line 246
    invoke-static {v4, v8}, Lru/stalker/anomaly/ModCheck;->join(Ljava/util/List;I)Ljava/lang/String;

    move-result-object v4

    new-instance v8, Ljava/lang/StringBuilder;

    const-string v10, "\u0421\u0446\u0435\u043d\u0430\u0440\u0438\u0438 "

    invoke-direct {v8, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v4, " \u0437\u0430\u043c\u0435\u043d\u044f\u044e\u0442\u0441\u044f \u0446\u0435\u043b\u0438\u043a\u043e\u043c: \u043f\u0440\u0430\u0432\u043a\u0438 \u0434\u0440\u0443\u0433\u0438\u0445 \u043c\u043e\u0434\u043e\u0432 \u0432 \u043d\u0438\u0445 \u043f\u0440\u043e\u043f\u0430\u0434\u0443\u0442. \u0421\u0442\u0430\u0432\u044c\u0442\u0435 \u0442\u0430\u043a\u043e\u0439 \u043c\u043e\u0434 \u043d\u0438\u0436\u0435 \u0442\u0435\u0445, \u0447\u0442\u043e \u043c\u0435\u043d\u044f\u044e\u0442 \u044d\u0442\u0438 \u0436\u0435 \u0441\u0446\u0435\u043d\u0430\u0440\u0438\u0438, \u2014 \u0438\u043b\u0438 \u0432\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u043e\u0434\u0438\u043d \u0438\u0437 \u043d\u0438\u0445."

    invoke-virtual {v8, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    .line 245
    invoke-virtual {v2, v3, v7, v4}, Lru/stalker/anomaly/ModCheck$Report;->add(ILjava/lang/String;Ljava/lang/String;)V

    :cond_32
    if-eqz v13, :cond_33

    if-nez v21, :cond_33

    if-eqz v19, :cond_33

    .line 249
    const-string v3, "\u0422\u0435\u043a\u0441\u0442\u044b \u0442\u043e\u043b\u044c\u043a\u043e \u043d\u0430 \u0430\u043d\u0433\u043b\u0438\u0439\u0441\u043a\u043e\u043c"

    const-string v4, "\u0412 \u0438\u0433\u0440\u0435 \u043d\u0430 \u0440\u0443\u0441\u0441\u043a\u043e\u043c \u043d\u0430\u0437\u0432\u0430\u043d\u0438\u044f \u0438 \u043e\u043f\u0438\u0441\u0430\u043d\u0438\u044f \u0438\u0437 \u043c\u043e\u0434\u0430 \u0431\u0443\u0434\u0443\u0442 \u043d\u0430 \u0430\u043d\u0433\u043b\u0438\u0439\u0441\u043a\u043e\u043c."

    const/4 v10, 0x0

    invoke-virtual {v2, v10, v3, v4}, Lru/stalker/anomaly/ModCheck$Report;->add(ILjava/lang/String;Ljava/lang/String;)V

    :cond_33
    const-wide/32 v3, 0x59682f00

    cmp-long v3, v17, v3

    if-lez v3, :cond_34

    .line 250
    invoke-static/range {v17 .. v18}, Lru/stalker/anomaly/ModDownload;->gb(J)Ljava/lang/String;

    move-result-object v3

    new-instance v4, Ljava/lang/StringBuilder;

    const-string v7, "\u041c\u043d\u043e\u0433\u043e \u0442\u0435\u043a\u0441\u0442\u0443\u0440: "

    invoke-direct {v4, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, " \u0413\u0411"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "\u041d\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0435 \u0441 8 \u0413\u0411 \u043f\u0430\u043c\u044f\u0442\u0438 \u0438 \u043c\u0435\u043d\u044c\u0448\u0435 \u0432\u043e\u0437\u043c\u043e\u0436\u043d\u044b \u043f\u043e\u0434\u0433\u0440\u0443\u0437\u043a\u0438 \u0438 \u0432\u044b\u043b\u0435\u0442\u044b \u043f\u043e \u043f\u0430\u043c\u044f\u0442\u0438. \u041a\u0440\u0443\u043f\u043d\u044b\u0435 \u0442\u0435\u043a\u0441\u0442\u0443\u0440\u044b \u0443\u043c\u0435\u043d\u044c\u0448\u0435\u043d\u044b \u0434\u043e 2048 \u0442\u043e\u0447\u0435\u043a."

    const/4 v15, 0x2

    invoke-virtual {v2, v15, v3, v4}, Lru/stalker/anomaly/ModCheck$Report;->add(ILjava/lang/String;Ljava/lang/String;)V

    .line 254
    :cond_34
    invoke-interface {v6}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_35
    :goto_d
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_3c

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Ljava/lang/String;

    .line 255
    invoke-interface {v0, v4}, Lru/stalker/anomaly/ModCheck$Files;->text(Ljava/lang/String;)[B

    move-result-object v6

    if-nez v6, :cond_36

    goto :goto_d

    .line 257
    :cond_36
    new-instance v7, Ljava/lang/String;

    sget-object v8, Lru/stalker/anomaly/ModLibrary;->CP1251:Ljava/nio/charset/Charset;

    invoke-direct {v7, v6, v8}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-static {v7}, Lru/stalker/anomaly/ModCheck;->stripLtx(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const/16 v11, 0x2f

    .line 258
    invoke-virtual {v4, v11}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v7

    const/4 v8, 0x1

    add-int/2addr v7, v8

    invoke-virtual {v4, v7}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v7

    .line 259
    invoke-virtual {v7, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v7

    .line 260
    sget-object v10, Lru/stalker/anomaly/ModCheck;->LTX_SECT:Ljava/util/regex/Pattern;

    invoke-virtual {v10, v6}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v6

    .line 261
    :goto_e
    invoke-virtual {v6}, Ljava/util/regex/Matcher;->find()Z

    move-result v10

    if-eqz v10, :cond_35

    .line 262
    invoke-virtual {v6, v8}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v10

    const/4 v15, 0x2

    .line 263
    invoke-virtual {v6, v15}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v8

    sget-object v12, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v8, v12}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    .line 264
    const-string v12, "!!"

    invoke-virtual {v10, v12}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v12

    if-eqz v12, :cond_38

    :cond_37
    :goto_f
    const/4 v8, 0x1

    goto :goto_e

    .line 265
    :cond_38
    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v12

    if-nez v12, :cond_3a

    const-string v12, "@"

    invoke-virtual {v10, v12}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v12

    if-eqz v12, :cond_39

    goto :goto_10

    .line 269
    :cond_39
    iget-object v10, v1, Lru/stalker/anomaly/ModCheck$Ref;->sections:Ljava/util/Set;

    invoke-interface {v10, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_37

    .line 270
    iget-object v10, v2, Lru/stalker/anomaly/ModCheck$Report;->missingSections:Ljava/util/Map;

    invoke-interface {v10, v8, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_f

    .line 266
    :cond_3a
    :goto_10
    iget-object v12, v1, Lru/stalker/anomaly/ModCheck$Ref;->sections:Ljava/util/Set;

    invoke-interface {v12, v8}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v12

    if-nez v12, :cond_3b

    iget-object v10, v2, Lru/stalker/anomaly/ModCheck$Report;->sectionsAdded:Ljava/util/Set;

    invoke-interface {v10, v8}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_f

    :cond_3b
    if-eqz v7, :cond_37

    .line 267
    invoke-virtual {v10}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-eqz v10, :cond_37

    iget-object v10, v2, Lru/stalker/anomaly/ModCheck$Report;->findings:Ljava/util/List;

    invoke-interface {v10}, Ljava/util/List;->size()I

    move-result v10

    const/16 v12, 0x3c

    if-ge v10, v12, :cond_37

    .line 268
    iget-object v10, v2, Lru/stalker/anomaly/ModCheck$Report;->missingSections:Ljava/util/Map;

    new-instance v12, Ljava/lang/StringBuilder;

    const-string v13, "="

    invoke-direct {v12, v13}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v12, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v8

    invoke-interface {v10, v8, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_f

    .line 274
    :cond_3c
    iget-object v3, v2, Lru/stalker/anomaly/ModCheck$Report;->sectionsAdded:Ljava/util/Set;

    invoke-interface {v3}, Ljava/util/Set;->isEmpty()Z

    move-result v3

    if-nez v3, :cond_3d

    const/4 v11, 0x1

    .line 275
    iput-boolean v11, v2, Lru/stalker/anomaly/ModCheck$Report;->breaksSaves:Z

    .line 276
    iget-object v3, v2, Lru/stalker/anomaly/ModCheck$Report;->sectionsAdded:Ljava/util/Set;

    invoke-interface {v3}, Ljava/util/Set;->size()I

    move-result v3

    iget-object v4, v2, Lru/stalker/anomaly/ModCheck$Report;->sectionsAdded:Ljava/util/Set;

    invoke-interface {v4}, Ljava/util/Set;->size()I

    move-result v4

    int-to-long v6, v4

    const-string v4, "\u0440\u0430\u0437\u0434\u0435\u043b\u0430"

    const-string v8, "\u0440\u0430\u0437\u0434\u0435\u043b\u043e\u0432"

    const-string v9, "\u0440\u0430\u0437\u0434\u0435\u043b"

    invoke-static {v6, v7, v9, v4, v8}, Lru/stalker/anomaly/ShopPage;->plural(JLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    new-instance v6, Ljava/lang/StringBuilder;

    const-string v7, "\u0414\u043e\u0431\u0430\u0432\u043b\u044f\u0435\u0442 \u043d\u043e\u0432\u043e\u0435: "

    invoke-direct {v6, v7}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " "

    invoke-virtual {v6, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    const-string v4, "\u041d\u043e\u0432\u044b\u0435 \u043f\u0440\u0435\u0434\u043c\u0435\u0442\u044b, \u043e\u0440\u0443\u0436\u0438\u0435, \u043f\u0435\u0440\u0441\u043e\u043d\u0430\u0436\u0438 \u0438\u043b\u0438 \u043d\u0430\u0441\u0442\u0440\u043e\u0439\u043a\u0438. \u0415\u0441\u043b\u0438 \u0443\u0434\u0430\u043b\u0438\u0442\u044c \u043c\u043e\u0434, \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f, \u0433\u0434\u0435 \u043e\u043d\u0438 \u0435\u0441\u0442\u044c, \u043f\u0435\u0440\u0435\u0441\u0442\u0430\u043d\u0443\u0442 \u0437\u0430\u0433\u0440\u0443\u0436\u0430\u0442\u044c\u0441\u044f."

    const/4 v10, 0x0

    invoke-virtual {v2, v10, v3, v4}, Lru/stalker/anomaly/ModCheck$Report;->add(ILjava/lang/String;Ljava/lang/String;)V

    .line 281
    :cond_3d
    new-instance v3, Ljava/util/HashSet;

    invoke-direct {v3}, Ljava/util/HashSet;-><init>()V

    .line 282
    invoke-interface {v5}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    :cond_3e
    :goto_11
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v5

    if-eqz v5, :cond_53

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v5

    check-cast v5, Ljava/lang/String;

    .line 283
    invoke-interface {v0, v5}, Lru/stalker/anomaly/ModCheck$Files;->text(Ljava/lang/String;)[B

    move-result-object v6

    if-nez v6, :cond_3f

    goto :goto_11

    .line 285
    :cond_3f
    sget-object v7, Lru/stalker/anomaly/ModCheck;->LUA_COMMENT:Ljava/util/regex/Pattern;

    sget-object v8, Lru/stalker/anomaly/ModCheck;->LUA_STRING:Ljava/util/regex/Pattern;

    new-instance v9, Ljava/lang/String;

    sget-object v10, Lru/stalker/anomaly/ModLibrary;->CP1251:Ljava/nio/charset/Charset;

    invoke-direct {v9, v6, v10}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-virtual {v8, v9}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v8

    const-string v9, "\"\""

    invoke-virtual {v8, v9}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v7, v8}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v7

    const-string v8, ""

    invoke-virtual {v7, v8}, Ljava/util/regex/Matcher;->replaceAll(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 286
    new-instance v8, Ljava/lang/String;

    sget-object v9, Lru/stalker/anomaly/ModLibrary;->CP1251:Ljava/nio/charset/Charset;

    invoke-direct {v8, v6, v9}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    .line 287
    invoke-virtual {v5}, Ljava/lang/String;->length()I

    move-result v6

    add-int/lit8 v6, v6, -0x7

    const/16 v11, 0x8

    invoke-virtual {v5, v11, v6}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v5

    .line 288
    const-string v6, "ui_mcm"

    invoke-virtual {v8, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-eqz v6, :cond_40

    const/4 v6, 0x1

    iput-boolean v6, v2, Lru/stalker/anomaly/ModCheck$Report;->usesMcm:Z

    .line 289
    :cond_40
    const-string v6, "save_state"

    invoke-virtual {v8, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_42

    const-string v6, "load_state"

    invoke-virtual {v8, v6}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v6

    if-nez v6, :cond_42

    const-string v6, "se_"

    invoke-virtual {v5, v6}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_41

    goto :goto_12

    :cond_41
    const/4 v6, 0x1

    goto :goto_13

    :cond_42
    :goto_12
    const/4 v6, 0x1

    iput-boolean v6, v2, Lru/stalker/anomaly/ModCheck$Report;->breaksSaves:Z

    .line 290
    :goto_13
    sget-object v9, Lru/stalker/anomaly/ModCheck;->DEFINE:Ljava/util/regex/Pattern;

    invoke-virtual {v9, v7}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v9

    .line 291
    :goto_14
    invoke-virtual {v9}, Ljava/util/regex/Matcher;->find()Z

    move-result v10

    const-string v12, "."

    if-eqz v10, :cond_45

    .line 292
    invoke-virtual {v9, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v10

    if-eqz v10, :cond_43

    invoke-virtual {v9, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v10

    goto :goto_15

    :cond_43
    const/4 v10, 0x3

    invoke-virtual {v9, v10}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v13

    move-object v10, v13

    .line 293
    :goto_15
    invoke-virtual {v9, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v13

    if-eqz v13, :cond_44

    const/4 v15, 0x2

    invoke-virtual {v9, v15}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v6

    goto :goto_16

    :cond_44
    const/4 v6, 0x4

    invoke-virtual {v9, v6}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v6

    .line 294
    :goto_16
    iget-object v13, v2, Lru/stalker/anomaly/ModCheck$Report;->defines:Ljava/util/Set;

    new-instance v14, Ljava/lang/StringBuilder;

    invoke-direct {v14}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v14, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v14}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-interface {v13, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    const/4 v6, 0x1

    goto :goto_14

    .line 296
    :cond_45
    sget-object v6, Lru/stalker/anomaly/ModCheck;->ADD_CB:Ljava/util/regex/Pattern;

    invoke-virtual {v6, v8}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v6

    .line 297
    :goto_17
    invoke-virtual {v6}, Ljava/util/regex/Matcher;->find()Z

    move-result v9

    if-eqz v9, :cond_46

    iget-object v9, v2, Lru/stalker/anomaly/ModCheck$Report;->callbacksAdded:Ljava/util/Set;

    const/4 v10, 0x1

    invoke-virtual {v6, v10}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v13

    invoke-interface {v9, v13}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_17

    :cond_46
    const/4 v10, 0x1

    .line 298
    sget-object v6, Lru/stalker/anomaly/ModCheck;->REG_CB:Ljava/util/regex/Pattern;

    invoke-virtual {v6, v8}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v6

    .line 299
    :cond_47
    :goto_18
    invoke-virtual {v6}, Ljava/util/regex/Matcher;->find()Z

    move-result v8

    if-eqz v8, :cond_48

    iget-object v8, v2, Lru/stalker/anomaly/ModCheck$Report;->callbacksUsed:Ljava/util/Map;

    invoke-virtual {v6, v10}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v9

    invoke-interface {v8, v9}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v8

    if-nez v8, :cond_47

    iget-object v8, v2, Lru/stalker/anomaly/ModCheck$Report;->callbacksUsed:Ljava/util/Map;

    invoke-virtual {v6, v10}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v9

    invoke-interface {v8, v9, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_18

    .line 301
    :cond_48
    invoke-interface {v3}, Ljava/util/Set;->clear()V

    .line 302
    sget-object v6, Lru/stalker/anomaly/ModCheck;->LOCAL:Ljava/util/regex/Pattern;

    invoke-virtual {v6, v7}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v6

    .line 303
    :goto_19
    invoke-virtual {v6}, Ljava/util/regex/Matcher;->find()Z

    move-result v8

    const-string v9, ","

    if-eqz v8, :cond_4a

    invoke-virtual {v6, v10}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {v8, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    array-length v9, v8

    const/4 v10, 0x0

    :goto_1a
    if-ge v10, v9, :cond_49

    aget-object v13, v8, v10

    invoke-virtual {v13}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v13

    invoke-interface {v3, v13}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v10, v10, 0x1

    goto :goto_1a

    :cond_49
    const/4 v10, 0x1

    goto :goto_19

    .line 304
    :cond_4a
    sget-object v6, Lru/stalker/anomaly/ModCheck;->FUNC_ARGS:Ljava/util/regex/Pattern;

    invoke-virtual {v6, v7}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v6

    .line 305
    :cond_4b
    invoke-virtual {v6}, Ljava/util/regex/Matcher;->find()Z

    move-result v8

    if-eqz v8, :cond_4c

    const/4 v8, 0x1

    invoke-virtual {v6, v8}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    array-length v10, v8

    const/4 v13, 0x0

    :goto_1b
    if-ge v13, v10, :cond_4b

    aget-object v14, v8, v13

    invoke-virtual {v14}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v14

    invoke-interface {v3, v14}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v13, v13, 0x1

    goto :goto_1b

    .line 306
    :cond_4c
    sget-object v6, Lru/stalker/anomaly/ModCheck;->FOR_VARS:Ljava/util/regex/Pattern;

    invoke-virtual {v6, v7}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v6

    .line 307
    :cond_4d
    invoke-virtual {v6}, Ljava/util/regex/Matcher;->find()Z

    move-result v8

    if-eqz v8, :cond_4e

    const/4 v8, 0x1

    invoke-virtual {v6, v8}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v10

    invoke-virtual {v10, v9}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v8

    array-length v10, v8

    const/4 v13, 0x0

    :goto_1c
    if-ge v13, v10, :cond_4d

    aget-object v14, v8, v13

    invoke-virtual {v14}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v14

    invoke-interface {v3, v14}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v13, v13, 0x1

    goto :goto_1c

    .line 308
    :cond_4e
    sget-object v6, Lru/stalker/anomaly/ModCheck;->CALL:Ljava/util/regex/Pattern;

    invoke-virtual {v6, v7}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v6

    .line 309
    :cond_4f
    :goto_1d
    invoke-virtual {v6}, Ljava/util/regex/Matcher;->find()Z

    move-result v7

    if-eqz v7, :cond_3e

    const/4 v8, 0x1

    .line 310
    invoke-virtual {v6, v8}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v7

    const/4 v15, 0x2

    invoke-virtual {v6, v15}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object v9

    .line 311
    invoke-interface {v3, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_4f

    sget-object v10, Lru/stalker/anomaly/ModCheck;->LUA_STD:Ljava/util/Set;

    invoke-interface {v10, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_4f

    invoke-virtual {v7, v5}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_50

    goto :goto_1d

    .line 312
    :cond_50
    iget-object v10, v1, Lru/stalker/anomaly/ModCheck$Ref;->namespaces:Ljava/util/Set;

    invoke-interface {v10, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-eqz v10, :cond_51

    .line 313
    iget-object v10, v1, Lru/stalker/anomaly/ModCheck$Ref;->exported:Ljava/util/Set;

    invoke-interface {v10, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_4f

    iget-object v10, v2, Lru/stalker/anomaly/ModCheck$Report;->needsFuncs:Ljava/util/Map;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v10, v7, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1d

    .line 316
    :cond_51
    iget-object v10, v1, Lru/stalker/anomaly/ModCheck$Ref;->modules:Ljava/util/Map;

    sget-object v13, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v7, v13}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v13

    invoke-interface {v10, v13}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Ljava/util/Set;

    if-eqz v10, :cond_52

    .line 318
    invoke-interface {v10, v9}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v10

    if-nez v10, :cond_4f

    iget-object v10, v2, Lru/stalker/anomaly/ModCheck$Report;->needsFuncs:Ljava/util/Map;

    new-instance v13, Ljava/lang/StringBuilder;

    invoke-direct {v13}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v13, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v13}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-interface {v10, v7, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_1d

    :cond_52
    const/16 v9, 0x5f

    .line 322
    invoke-virtual {v7, v9}, Ljava/lang/String;->indexOf(I)I

    move-result v9

    if-lez v9, :cond_4f

    sget-object v9, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v7, v9}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v9

    invoke-virtual {v7, v9}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v9

    if-eqz v9, :cond_4f

    iget-object v9, v2, Lru/stalker/anomaly/ModCheck$Report;->provides:Ljava/util/Set;

    invoke-interface {v9, v7}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_4f

    iget-object v9, v2, Lru/stalker/anomaly/ModCheck$Report;->needsModules:Ljava/util/Map;

    .line 323
    invoke-interface {v9, v7}, Ljava/util/Map;->containsKey(Ljava/lang/Object;)Z

    move-result v9

    if-nez v9, :cond_4f

    .line 324
    iget-object v9, v2, Lru/stalker/anomaly/ModCheck$Report;->needsModules:Ljava/util/Map;

    invoke-interface {v9, v7, v5}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto/16 :goto_1d

    .line 328
    :cond_53
    iget-object v0, v2, Lru/stalker/anomaly/ModCheck$Report;->needsFuncs:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    iget-object v3, v2, Lru/stalker/anomaly/ModCheck$Report;->defines:Ljava/util/Set;

    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lru/stalker/anomaly/ModCheck$$ExternalSyntheticLambda0;

    invoke-direct {v4, v3}, Lru/stalker/anomaly/ModCheck$$ExternalSyntheticLambda0;-><init>(Ljava/util/Set;)V

    invoke-interface {v0, v4}, Ljava/util/Set;->removeIf(Ljava/util/function/Predicate;)Z

    .line 329
    iget-object v0, v2, Lru/stalker/anomaly/ModCheck$Report;->needsModules:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    iget-object v3, v2, Lru/stalker/anomaly/ModCheck$Report;->provides:Ljava/util/Set;

    invoke-static {v3}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lru/stalker/anomaly/ModCheck$$ExternalSyntheticLambda0;

    invoke-direct {v4, v3}, Lru/stalker/anomaly/ModCheck$$ExternalSyntheticLambda0;-><init>(Ljava/util/Set;)V

    invoke-interface {v0, v4}, Ljava/util/Set;->removeIf(Ljava/util/function/Predicate;)Z

    .line 330
    iget-boolean v0, v2, Lru/stalker/anomaly/ModCheck$Report;->breaksSaves:Z

    if-eqz v0, :cond_54

    iget v0, v2, Lru/stalker/anomaly/ModCheck$Report;->scripts:I

    if-lez v0, :cond_54

    iget-object v0, v2, Lru/stalker/anomaly/ModCheck$Report;->sectionsAdded:Ljava/util/Set;

    invoke-interface {v0}, Ljava/util/Set;->isEmpty()Z

    move-result v0

    if-eqz v0, :cond_54

    .line 331
    const-string v0, "\u0425\u0440\u0430\u043d\u0438\u0442 \u0434\u0430\u043d\u043d\u044b\u0435 \u0432 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f\u0445"

    const-string v3, "\u041c\u043e\u0434 \u0437\u0430\u043f\u0438\u0441\u044b\u0432\u0430\u0435\u0442 \u0441\u0432\u043e\u0451 \u0432 \u0441\u043e\u0445\u0440\u0430\u043d\u0435\u043d\u0438\u044f. \u0423\u0434\u0430\u043b\u0435\u043d\u0438\u0435 \u043c\u043e\u0434\u0430 \u043f\u043e\u0441\u0440\u0435\u0434\u0438 \u043f\u0440\u043e\u0445\u043e\u0436\u0434\u0435\u043d\u0438\u044f \u043c\u043e\u0436\u0435\u0442 \u0438\u0445 \u0438\u0441\u043f\u043e\u0440\u0442\u0438\u0442\u044c."

    const/4 v10, 0x0

    invoke-virtual {v2, v10, v0, v3}, Lru/stalker/anomaly/ModCheck$Report;->add(ILjava/lang/String;Ljava/lang/String;)V

    .line 332
    :cond_54
    iget-object v0, v2, Lru/stalker/anomaly/ModCheck$Report;->callbacksUsed:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->keySet()Ljava/util/Set;

    move-result-object v0

    new-instance v3, Lru/stalker/anomaly/ModCheck$$ExternalSyntheticLambda1;

    invoke-direct {v3, v1, v2}, Lru/stalker/anomaly/ModCheck$$ExternalSyntheticLambda1;-><init>(Lru/stalker/anomaly/ModCheck$Ref;Lru/stalker/anomaly/ModCheck$Report;)V

    invoke-interface {v0, v3}, Ljava/util/Set;->removeIf(Ljava/util/function/Predicate;)Z

    return-object v2

    .line 219
    :cond_55
    :goto_1e
    iget v0, v2, Lru/stalker/anomaly/ModCheck$Report;->shaders:I

    if-lez v0, :cond_56

    const-string v0, "\u041c\u043e\u0434 \u0441\u043e\u0441\u0442\u043e\u0438\u0442 \u0438\u0437 \u0448\u0435\u0439\u0434\u0435\u0440\u043e\u0432 \u0434\u043b\u044f \u041f\u041a (\u0414\u0438\u0440\u0435\u043a\u0442\u0418\u043a\u0441). \u0423 \u043d\u0430\u0448\u0435\u0433\u043e \u043f\u043e\u0440\u0442\u0430 \u0441\u0432\u043e\u044f \u0433\u0440\u0430\u0444\u0438\u043a\u0430 \u043d\u0430 \u041e\u043f\u0435\u043d\u0413\u041b, \u0442\u0430\u043a\u0438\u0435 \u0448\u0435\u0439\u0434\u0435\u0440\u044b \u043d\u0435 \u043f\u043e\u0434\u043a\u043b\u044e\u0447\u0430\u044e\u0442\u0441\u044f."

    goto :goto_1f

    .line 220
    :cond_56
    const-string v0, "\u0412 \u0430\u0440\u0445\u0438\u0432\u0435 \u043d\u0435\u0442 \u043f\u0430\u043f\u043a\u0438 gamedata \u0441 \u0444\u0430\u0439\u043b\u0430\u043c\u0438 \u0438\u0433\u0440\u044b."

    .line 218
    :goto_1f
    const-string v1, "\u0414\u043b\u044f \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0430 \u0432 \u043c\u043e\u0434\u0435 \u043d\u0438\u0447\u0435\u0433\u043e \u043d\u0435\u0442"

    const/4 v3, 0x3

    invoke-virtual {v2, v3, v1, v0}, Lru/stalker/anomaly/ModCheck$Report;->add(ILjava/lang/String;Ljava/lang/String;)V

    .line 221
    invoke-virtual {v2, v3}, Lru/stalker/anomaly/ModCheck$Report;->worst(I)V

    return-object v2
.end method

.method static join(Ljava/util/List;I)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;I)",
            "Ljava/lang/String;"
        }
    .end annotation

    .line 341
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const/4 v1, 0x0

    .line 342
    :goto_0
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v2

    if-ge v1, v2, :cond_1

    if-ge v1, p1, :cond_1

    if-lez v1, :cond_0

    .line 343
    const-string v2, ", "

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 344
    :cond_0
    invoke-interface {p0, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/lang/String;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    add-int/lit8 v1, v1, 0x1

    goto :goto_0

    .line 346
    :cond_1
    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result v1

    if-le v1, p1, :cond_2

    const-string v1, " \u0438 \u0435\u0449\u0451 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-interface {p0}, Ljava/util/List;->size()I

    move-result p0

    sub-int/2addr p0, p1

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    .line 347
    :cond_2
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$check$0(Lru/stalker/anomaly/ModCheck$Ref;Lru/stalker/anomaly/ModCheck$Report;Ljava/lang/String;)Z
    .locals 0

    .line 332
    iget-object p0, p0, Lru/stalker/anomaly/ModCheck$Ref;->callbacks:Ljava/util/Set;

    invoke-interface {p0, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    iget-object p0, p1, Lru/stalker/anomaly/ModCheck$Report;->callbacksAdded:Ljava/util/Set;

    invoke-interface {p0, p2}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p0

    if-eqz p0, :cond_0

    goto :goto_0

    :cond_0
    const/4 p0, 0x0

    return p0

    :cond_1
    :goto_0
    const/4 p0, 0x1

    return p0
.end method

.method static libName(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 391
    sget-object v0, Lru/stalker/anomaly/ModCheck;->KNOWN_LIBS:Ljava/util/Map;

    invoke-interface {v0, p0}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    if-eqz v0, :cond_0

    .line 392
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u00ab"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\u00bb ("

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ".script)"

    invoke-virtual {v1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, ".script"

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static declared-synchronized ref(Landroid/content/Context;)Lru/stalker/anomaly/ModCheck$Ref;
    .locals 7

    const-class v0, Lru/stalker/anomaly/ModCheck;

    monitor-enter v0

    .line 96
    :try_start_0
    sget-object v1, Lru/stalker/anomaly/ModCheck;->ref:Lru/stalker/anomaly/ModCheck$Ref;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    if-eqz v1, :cond_0

    monitor-exit v0

    return-object v1

    .line 97
    :cond_0
    :try_start_1
    new-instance v1, Lru/stalker/anomaly/ModCheck$Ref;

    invoke-direct {v1}, Lru/stalker/anomaly/ModCheck$Ref;-><init>()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 98
    :try_start_2
    new-instance v2, Ljava/io/BufferedReader;

    new-instance v3, Ljava/io/InputStreamReader;

    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    const-string v4, "anomaly/mod_ref.txt"

    invoke-virtual {p0, v4}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v3, p0, v4}, Ljava/io/InputStreamReader;-><init>(Ljava/io/InputStream;Ljava/nio/charset/Charset;)V

    invoke-direct {v2, v3}, Ljava/io/BufferedReader;-><init>(Ljava/io/Reader;)V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    .line 100
    :cond_1
    :goto_0
    :try_start_3
    invoke-virtual {v2}, Ljava/io/BufferedReader;->readLine()Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_a

    .line 101
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v3

    const/4 v4, 0x3

    if-lt v3, v4, :cond_1

    const/4 v3, 0x1

    invoke-virtual {p0, v3}, Ljava/lang/String;->charAt(I)C

    move-result v4

    const/16 v5, 0x20

    if-eq v4, v5, :cond_2

    goto :goto_0

    :cond_2
    const/4 v4, 0x2

    .line 102
    invoke-virtual {p0, v4}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v4

    const/4 v5, 0x0

    .line 103
    invoke-virtual {p0, v5}, Ljava/lang/String;->charAt(I)C

    move-result p0

    const/16 v6, 0x43

    if-eq p0, v6, :cond_9

    const/16 v6, 0x53

    if-eq p0, v6, :cond_8

    const/16 v6, 0x45

    if-eq p0, v6, :cond_7

    const/16 v6, 0x46

    if-eq p0, v6, :cond_6

    const/16 v6, 0x4d

    if-eq p0, v6, :cond_4

    const/16 v3, 0x4e

    if-eq p0, v3, :cond_3

    goto :goto_0

    .line 106
    :cond_3
    iget-object p0, v1, Lru/stalker/anomaly/ModCheck$Ref;->namespaces:Ljava/util/Set;

    invoke-interface {p0, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 110
    :cond_4
    const-string p0, " "

    invoke-virtual {v4, p0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 111
    new-instance v4, Ljava/util/HashSet;

    invoke-direct {v4}, Ljava/util/HashSet;-><init>()V

    .line 112
    :goto_1
    array-length v6, p0

    if-ge v3, v6, :cond_5

    aget-object v6, p0, v3

    invoke-interface {v4, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 113
    :cond_5
    iget-object v3, v1, Lru/stalker/anomaly/ModCheck$Ref;->modules:Ljava/util/Map;

    aget-object p0, p0, v5

    invoke-interface {v3, p0, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    goto :goto_0

    .line 105
    :cond_6
    iget-object p0, v1, Lru/stalker/anomaly/ModCheck$Ref;->files:Ljava/util/Set;

    invoke-interface {p0, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 107
    :cond_7
    iget-object p0, v1, Lru/stalker/anomaly/ModCheck$Ref;->exported:Ljava/util/Set;

    const-string v3, " "

    invoke-virtual {v4, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z

    goto :goto_0

    .line 104
    :cond_8
    iget-object p0, v1, Lru/stalker/anomaly/ModCheck$Ref;->sections:Ljava/util/Set;

    invoke-interface {p0, v4}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 108
    :cond_9
    iget-object p0, v1, Lru/stalker/anomaly/ModCheck$Ref;->callbacks:Ljava/util/Set;

    const-string v3, " "

    invoke-virtual {v4, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v3

    invoke-static {p0, v3}, Ljava/util/Collections;->addAll(Ljava/util/Collection;[Ljava/lang/Object;)Z
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto/16 :goto_0

    .line 119
    :cond_a
    :try_start_4
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    goto :goto_3

    :catchall_0
    move-exception p0

    .line 98
    :try_start_5
    invoke-virtual {v2}, Ljava/io/BufferedReader;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v2

    :try_start_6
    invoke-virtual {p0, v2}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw p0
    :try_end_6
    .catch Ljava/lang/Exception; {:try_start_6 .. :try_end_6} :catch_0
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    :catch_0
    move-exception p0

    .line 120
    :try_start_7
    const-string v2, "ModCheck"

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u043d\u0435\u0442 \u0441\u043f\u0440\u0430\u0432\u043e\u0447\u043d\u0438\u043a\u0430 mod_ref.txt: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v2, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 122
    :goto_3
    sput-object v1, Lru/stalker/anomaly/ModCheck;->ref:Lru/stalker/anomaly/ModCheck$Ref;
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_2

    .line 123
    monitor-exit v0

    return-object v1

    :catchall_2
    move-exception p0

    :try_start_8
    monitor-exit v0
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    throw p0
.end method

.method private static stripLtx(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 337
    const-string v0, ";[^\\n]*|//[^\\n]*"

    const-string v1, ""

    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replaceAll(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method
