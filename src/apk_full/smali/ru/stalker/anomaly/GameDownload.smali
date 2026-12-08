.class final Lru/stalker/anomaly/GameDownload;
.super Ljava/lang/Object;
.source "GameDownload.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/anomaly/GameDownload$Listener;,
        Lru/stalker/anomaly/GameDownload$Fatal;,
        Lru/stalker/anomaly/GameDownload$Item;,
        Lru/stalker/anomaly/GameDownload$Cancelled;,
        Lru/stalker/anomaly/GameDownload$HttpError;,
        Lru/stalker/anomaly/GameDownload$FolderWriter;,
        Lru/stalker/anomaly/GameDownload$ZipStream;,
        Lru/stalker/anomaly/GameDownload$Entry;
    }
.end annotation


# static fields
.field private static final DIRECT_FILES:[Ljava/lang/String;

.field private static final DIRECT_OPTIONAL:[Ljava/lang/String;

.field private static final GAME_BYTES:J = 0x401332c00L

.field private static final GAME_DIRS:[Ljava/lang/String;

.field private static final IP_FILES:Ljava/lang/String; = "http://64.188.91.228/files/"

.field private static final MAX_RETRIES:I = 0x28

.field private static final NO_SPACE:Ljava/lang/String; = "\u041d\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0435 \u0437\u0430\u043a\u043e\u043d\u0447\u0438\u043b\u043e\u0441\u044c \u043c\u0435\u0441\u0442\u043e. \u041e\u0441\u0432\u043e\u0431\u043e\u0434\u0438\u0442\u0435 \u043c\u0435\u0441\u0442\u043e \u0438 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0421\u043a\u0430\u0447\u0430\u0442\u044c\u00bb \u2014 \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u043f\u0440\u043e\u0434\u043e\u043b\u0436\u0438\u0442\u0441\u044f."

.field static final PART_PREFIX:Ljava/lang/String; = ".download_"

.field private static final SITE_FILES:Ljava/lang/String; = "https://stalker-mobile.ru/files/"

.field private static final SNAPSHOT_EVERY:J = 0x10000000L

.field private static final SNAPSHOT_MIN:J = 0x1000000L

.field private static final SNAPSHOT_PERIOD_MS:J = 0xea60L

.field private static final YA:Ljava/lang/String; = "https://cloud-api.yandex.net/v1/disk/public/resources"


# instance fields
.field private volatile active:Ljava/net/HttpURLConnection;

.field private final dir:Ljava/io/File;

.field private lastReport:J

.field private final link:Ljava/lang/String;

.field private final prefs:Landroid/content/SharedPreferences;

.field private siteFails:I

.field private final stop:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final ui:Lru/stalker/anomaly/GameDownload$Listener;

.field private yandexKey:Ljava/lang/String;


# direct methods
.method static bridge synthetic -$$Nest$fgetprefs(Lru/stalker/anomaly/GameDownload;)Landroid/content/SharedPreferences;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/GameDownload;->prefs:Landroid/content/SharedPreferences;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetui(Lru/stalker/anomaly/GameDownload;)Lru/stalker/anomaly/GameDownload$Listener;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/GameDownload;->ui:Lru/stalker/anomaly/GameDownload$Listener;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mcheck(Lru/stalker/anomaly/GameDownload;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/GameDownload;->check()V

    return-void
.end method

.method static bridge synthetic -$$Nest$mdeleteSnapshots(Lru/stalker/anomaly/GameDownload;Ljava/lang/String;)V
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/anomaly/GameDownload;->deleteSnapshots(Ljava/lang/String;)V

    return-void
.end method

.method static bridge synthetic -$$Nest$mprogress(Lru/stalker/anomaly/GameDownload;Ljava/lang/String;JJ)V
    .locals 0

    invoke-direct/range {p0 .. p5}, Lru/stalker/anomaly/GameDownload;->progress(Ljava/lang/String;JJ)V

    return-void
.end method

.method static bridge synthetic -$$Nest$msnapshotFile(Lru/stalker/anomaly/GameDownload;Ljava/lang/String;I)Ljava/io/File;
    .locals 0

    invoke-direct {p0, p1, p2}, Lru/stalker/anomaly/GameDownload;->snapshotFile(Ljava/lang/String;I)Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mtarget(Lru/stalker/anomaly/GameDownload;Ljava/lang/String;)Ljava/io/File;
    .locals 0

    invoke-direct {p0, p1}, Lru/stalker/anomaly/GameDownload;->target(Ljava/lang/String;)Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smlastSegment(Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    invoke-static {p0}, Lru/stalker/anomaly/GameDownload;->lastSegment(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static bridge synthetic -$$Nest$smle64([BI)J
    .locals 0

    invoke-static {p0, p1}, Lru/stalker/anomaly/GameDownload;->le64([BI)J

    move-result-wide p0

    return-wide p0
.end method

.method static bridge synthetic -$$Nest$smpartOf(Ljava/io/File;)Ljava/io/File;
    .locals 0

    invoke-static {p0}, Lru/stalker/anomaly/GameDownload;->partOf(Ljava/io/File;)Ljava/io/File;

    move-result-object p0

    return-object p0
.end method

.method static constructor <clinit>()V
    .locals 68

    .line 54
    const-string v66, "db/textures/textures_weapons.db1"

    const-string v67, "db/textures/textures_weapons.db2"

    const-string v1, "db/configs/ai.db0"

    const-string v2, "db/configs/configs.db0"

    const-string v3, "db/configs/scripts.db0"

    const-string v4, "db/configs/spawns.db0"

    const-string v5, "db/files.db0"

    const-string v6, "db/levels/level_jupiter.db0"

    const-string v7, "db/levels/level_jupiter_underground.db0"

    const-string v8, "db/levels/level_k00_marsh.db0"

    const-string v9, "db/levels/level_k01_darkscape.db0"

    const-string v10, "db/levels/level_k02_trucks_cemetery.db0"

    const-string v11, "db/levels/level_l01_escape.db0"

    const-string v12, "db/levels/level_l02_garbage.db0"

    const-string v13, "db/levels/level_l03_agroprom.db0"

    const-string v14, "db/levels/level_l03u_agr_underground.db0"

    const-string v15, "db/levels/level_l04_darkvalley.db0"

    const-string v16, "db/levels/level_l04u_labx18.db0"

    const-string v17, "db/levels/level_l05_bar.db0"

    const-string v18, "db/levels/level_l06_rostok.db0"

    const-string v19, "db/levels/level_l07_military.db0"

    const-string v20, "db/levels/level_l08_yantar.db0"

    const-string v21, "db/levels/level_l08u_brainlab.db0"

    const-string v22, "db/levels/level_l09_deadcity.db0"

    const-string v23, "db/levels/level_l10_limansk.db0"

    const-string v24, "db/levels/level_l10_radar.db0"

    const-string v25, "db/levels/level_l10_red_forest.db0"

    const-string v26, "db/levels/level_l10u_bunker.db0"

    const-string v27, "db/levels/level_l11_hospital.db0"

    const-string v28, "db/levels/level_l11_pripyat.db0"

    const-string v29, "db/levels/level_l12_stancia.db0"

    const-string v30, "db/levels/level_l12_stancia_2.db0"

    const-string v31, "db/levels/level_l12u_control_monolith.db0"

    const-string v32, "db/levels/level_l12u_sarcofag.db0"

    const-string v33, "db/levels/level_l13_generators.db0"

    const-string v34, "db/levels/level_l13u_warlab.db0"

    const-string v35, "db/levels/level_labx8.db0"

    const-string v36, "db/levels/level_pripyat.db0"

    const-string v37, "db/levels/level_y04_pole.db0"

    const-string v38, "db/levels/level_zaton.db0"

    const-string v39, "db/levels/levels.db0"

    const-string v40, "db/meshes/anims.db0"

    const-string v41, "db/meshes/meshes.db0"

    const-string v42, "db/meshes/meshes_actors.db0"

    const-string v43, "db/meshes/meshes_dynamics.db0"

    const-string v44, "db/meshes/meshes_weapons.db0"

    const-string v45, "db/shaders.db0"

    const-string v46, "db/sounds/sounds.db0"

    const-string v47, "db/sounds/sounds_ambient.db0"

    const-string v48, "db/sounds/sounds_music.db0"

    const-string v49, "db/sounds/sounds_voices.db0"

    const-string v50, "db/textures/textures.db0"

    const-string v51, "db/textures/textures.db1"

    const-string v52, "db/textures/textures.db2"

    const-string v53, "db/textures/textures.db3"

    const-string v54, "db/textures/textures.db4"

    const-string v55, "db/textures/textures_actors.db0"

    const-string v56, "db/textures/textures_actors.db1"

    const-string v57, "db/textures/textures_concrete.db0"

    const-string v58, "db/textures/textures_concrete.db1"

    const-string v59, "db/textures/textures_detail.db0"

    const-string v60, "db/textures/textures_metal.db0"

    const-string v61, "db/textures/textures_metal.db1"

    const-string v62, "db/textures/textures_sky.db0"

    const-string v63, "db/textures/textures_stone.db0"

    const-string v64, "db/textures/textures_ui.db0"

    const-string v65, "db/textures/textures_weapons.db0"

    filled-new-array/range {v1 .. v67}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/GameDownload;->DIRECT_FILES:[Ljava/lang/String;

    const/4 v0, 0x0

    .line 79
    new-array v0, v0, [Ljava/lang/String;

    sput-object v0, Lru/stalker/anomaly/GameDownload;->DIRECT_OPTIONAL:[Ljava/lang/String;

    .line 80
    const-string v5, "db/sounds"

    const-string v6, "db/textures"

    const-string v1, "db"

    const-string v2, "db/configs"

    const-string v3, "db/levels"

    const-string v4, "db/meshes"

    filled-new-array/range {v1 .. v6}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/GameDownload;->GAME_DIRS:[Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Ljava/io/File;Ljava/lang/String;Landroid/content/SharedPreferences;Lru/stalker/anomaly/GameDownload$Listener;Ljava/util/concurrent/atomic/AtomicBoolean;)V
    .locals 0

    .line 102
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 103
    iput-object p1, p0, Lru/stalker/anomaly/GameDownload;->dir:Ljava/io/File;

    .line 104
    invoke-static {p2}, Lru/stalker/anomaly/GameDownload;->normalizeLink(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/anomaly/GameDownload;->link:Ljava/lang/String;

    .line 105
    iput-object p3, p0, Lru/stalker/anomaly/GameDownload;->prefs:Landroid/content/SharedPreferences;

    .line 106
    iput-object p4, p0, Lru/stalker/anomaly/GameDownload;->ui:Lru/stalker/anomaly/GameDownload$Listener;

    .line 107
    iput-object p5, p0, Lru/stalker/anomaly/GameDownload;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    return-void
.end method

.method private archiveBytes()J
    .locals 14

    .line 854
    sget-object v0, Lru/stalker/anomaly/GameDownload;->GAME_DIRS:[Ljava/lang/String;

    array-length v1, v0

    const-wide/16 v2, 0x0

    const/4 v4, 0x0

    move v5, v4

    :goto_0
    if-ge v5, v1, :cond_2

    aget-object v6, v0, v5

    .line 855
    new-instance v7, Ljava/io/File;

    iget-object v8, p0, Lru/stalker/anomaly/GameDownload;->dir:Ljava/io/File;

    invoke-direct {v7, v8, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v7}, Ljava/io/File;->listFiles()[Ljava/io/File;

    move-result-object v7

    if-eqz v7, :cond_1

    .line 856
    array-length v8, v7

    move v9, v4

    :goto_1
    if-ge v9, v8, :cond_1

    aget-object v10, v7, v9

    invoke-virtual {v10}, Ljava/io/File;->isFile()Z

    move-result v11

    if-eqz v11, :cond_0

    invoke-virtual {v10}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v11

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, "/"

    invoke-virtual {v12, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v11

    invoke-static {v11}, Lru/stalker/anomaly/GameDownload;->targetOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v11

    if-eqz v11, :cond_0

    invoke-virtual {v10}, Ljava/io/File;->length()J

    move-result-wide v10

    add-long/2addr v2, v10

    :cond_0
    add-int/lit8 v9, v9, 0x1

    goto :goto_1

    :cond_1
    add-int/lit8 v5, v5, 0x1

    goto :goto_0

    :cond_2
    return-wide v2
.end method

.method private check()V
    .locals 1
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lru/stalker/anomaly/GameDownload$Cancelled;
        }
    .end annotation

    .line 1223
    iget-object v0, p0, Lru/stalker/anomaly/GameDownload;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    :cond_0
    new-instance v0, Lru/stalker/anomaly/GameDownload$Cancelled;

    invoke-direct {v0}, Lru/stalker/anomaly/GameDownload$Cancelled;-><init>()V

    throw v0
.end method

.method private checkSpace(J)V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Lru/stalker/anomaly/GameDownload$Fatal;
        }
    .end annotation

    .line 1242
    iget-object v0, p0, Lru/stalker/anomaly/GameDownload;->dir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->getUsableSpace()J

    move-result-wide v0

    const-wide/16 v2, 0x0

    cmp-long v2, p1, v2

    if-lez v2, :cond_1

    const-wide/32 v2, 0xc800000

    add-long/2addr v2, p1

    cmp-long v2, v0, v2

    if-ltz v2, :cond_0

    goto :goto_0

    .line 1244
    :cond_0
    new-instance v2, Lru/stalker/anomaly/GameDownload$Fatal;

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    long-to-double p1, p1

    const-wide v4, 0x41cdcd6500000000L    # 1.0E9

    div-double/2addr p1, v4

    .line 1245
    invoke-static {p1, p2}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p1

    long-to-double v0, v0

    div-double/2addr v0, v4

    invoke-static {v0, v1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p2

    filled-new-array {p1, p2}, [Ljava/lang/Object;

    move-result-object p1

    .line 1244
    const-string p2, "\u041d\u0435 \u0445\u0432\u0430\u0442\u0430\u0435\u0442 \u043c\u0435\u0441\u0442\u0430: \u043d\u0443\u0436\u043d\u043e \u0435\u0449\u0451 %.1f \u0413\u0411, \u0441\u0432\u043e\u0431\u043e\u0434\u043d\u043e %.1f \u0413\u0411"

    invoke-static {v3, p2, p1}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const/16 p2, 0x2e

    const/16 v0, 0x2c

    .line 1245
    invoke-virtual {p1, p2, v0}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ". \u041e\u0441\u0432\u043e\u0431\u043e\u0434\u0438\u0442\u0435 \u043c\u0435\u0441\u0442\u043e \u0438 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0421\u043a\u0430\u0447\u0430\u0442\u044c\u00bb \u0441\u043d\u043e\u0432\u0430."

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v2, p1}, Lru/stalker/anomaly/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_1
    :goto_0
    return-void
.end method

.method private deleteSnapshots(Ljava/lang/String;)V
    .locals 2

    const/4 v0, -0x1

    :goto_0
    const/4 v1, 0x1

    if-gt v0, v1, :cond_0

    .line 603
    invoke-direct {p0, p1, v0}, Lru/stalker/anomaly/GameDownload;->snapshotFile(Ljava/lang/String;I)Ljava/io/File;

    move-result-object v1

    invoke-virtual {v1}, Ljava/io/File;->delete()Z

    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_0
    return-void
.end method

.method private download7z(Lru/stalker/anomaly/GameDownload$Item;)V
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v1, p0

    .line 504
    invoke-direct/range {p0 .. p1}, Lru/stalker/anomaly/GameDownload;->urlFor(Lru/stalker/anomaly/GameDownload$Item;)Ljava/lang/String;

    move-result-object v0

    const/4 v2, 0x0

    move-object v4, v2

    const/4 v5, 0x0

    move-object v2, v0

    :goto_0
    if-nez v4, :cond_1

    .line 507
    invoke-direct {v1}, Lru/stalker/anomaly/GameDownload;->check()V

    .line 509
    :try_start_0
    iget-object v0, v1, Lru/stalker/anomaly/GameDownload;->ui:Lru/stalker/anomaly/GameDownload$Listener;

    const-string v6, "\u0427\u0438\u0442\u0430\u044e \u043e\u0433\u043b\u0430\u0432\u043b\u0435\u043d\u0438\u0435 \u0430\u0440\u0445\u0438\u0432\u0430\u2026"

    invoke-interface {v0, v6}, Lru/stalker/anomaly/GameDownload$Listener;->onStatus(Ljava/lang/String;)V

    .line 511
    new-instance v0, Lru/stalker/anomaly/GameDownload$$ExternalSyntheticLambda0;

    invoke-direct {v0, v1, v2}, Lru/stalker/anomaly/GameDownload$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/GameDownload;Ljava/lang/String;)V

    invoke-static {v0}, Lru/stalker/anomaly/SevenZip;->read(Lru/stalker/anomaly/SevenZip$Ranges;)Lru/stalker/anomaly/SevenZip;

    move-result-object v4
    :try_end_0
    .catch Lru/stalker/anomaly/GameDownload$Cancelled; {:try_start_0 .. :try_end_0} :catch_2
    .catch Lru/stalker/anomaly/GameDownload$Fatal; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_0

    :catch_0
    move-exception v0

    add-int/lit8 v6, v5, 0x1

    .line 515
    invoke-direct {v1, v5, v0}, Lru/stalker/anomaly/GameDownload;->retryPause(ILjava/io/IOException;)V

    .line 516
    iget-object v0, v1, Lru/stalker/anomaly/GameDownload;->yandexKey:Ljava/lang/String;

    if-eqz v0, :cond_0

    invoke-direct/range {p0 .. p1}, Lru/stalker/anomaly/GameDownload;->urlFor(Lru/stalker/anomaly/GameDownload$Item;)Ljava/lang/String;

    move-result-object v0

    move-object v2, v0

    :cond_0
    move v5, v6

    goto :goto_0

    :catch_1
    move-exception v0

    goto :goto_1

    :catch_2
    move-exception v0

    .line 513
    :goto_1
    throw v0

    .line 520
    :cond_1
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    .line 521
    iget-object v2, v4, Lru/stalker/anomaly/SevenZip;->folders:Ljava/util/List;

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const-wide/16 v6, 0x0

    const-wide/16 v8, 0x0

    :cond_2
    :goto_2
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v10

    if-eqz v10, :cond_8

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v10

    check-cast v10, Lru/stalker/anomaly/SevenZip$Folder;

    .line 523
    iget-object v11, v10, Lru/stalker/anomaly/SevenZip$Folder;->files:Ljava/util/List;

    invoke-interface {v11}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v11

    const/4 v12, 0x0

    const/4 v13, 0x0

    :cond_3
    :goto_3
    invoke-interface {v11}, Ljava/util/Iterator;->hasNext()Z

    move-result v14

    if-eqz v14, :cond_5

    invoke-interface {v11}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v14

    check-cast v14, Lru/stalker/anomaly/SevenZip$Entry;

    .line 524
    iget-object v15, v14, Lru/stalker/anomaly/SevenZip$Entry;->name:Ljava/lang/String;

    invoke-static {v15}, Lru/stalker/anomaly/GameDownload;->targetOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    if-nez v15, :cond_4

    goto :goto_3

    .line 527
    :cond_4
    new-instance v12, Ljava/io/File;

    iget-object v3, v1, Lru/stalker/anomaly/GameDownload;->dir:Ljava/io/File;

    invoke-direct {v12, v3, v15}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-virtual {v12}, Ljava/io/File;->length()J

    move-result-wide v16

    iget-wide v4, v14, Lru/stalker/anomaly/SevenZip$Entry;->size:J

    cmp-long v3, v16, v4

    const/4 v12, 0x1

    if-eqz v3, :cond_3

    .line 529
    iget-wide v3, v14, Lru/stalker/anomaly/SevenZip$Entry;->size:J

    add-long/2addr v6, v3

    move v13, v12

    goto :goto_3

    :cond_5
    if-eqz v12, :cond_2

    if-nez v13, :cond_6

    goto :goto_2

    .line 533
    :cond_6
    invoke-virtual {v10}, Lru/stalker/anomaly/SevenZip$Folder;->supported()Z

    move-result v3

    if-eqz v3, :cond_7

    .line 534
    invoke-interface {v0, v10}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 535
    iget-wide v3, v10, Lru/stalker/anomaly/SevenZip$Folder;->packSize:J

    add-long/2addr v8, v3

    goto :goto_2

    .line 533
    :cond_7
    new-instance v0, Lru/stalker/anomaly/GameDownload$Fatal;

    const-string v2, "\u0410\u0440\u0445\u0438\u0432 \u0441\u0436\u0430\u0442 \u043d\u0435\u043f\u043e\u0434\u0434\u0435\u0440\u0436\u0438\u0432\u0430\u0435\u043c\u044b\u043c \u0441\u043f\u043e\u0441\u043e\u0431\u043e\u043c. \u041d\u0443\u0436\u0435\u043d \u0430\u0440\u0445\u0438\u0432 \u00ab\u0410\u043d\u043e\u043c\u0430\u043b\u0438\u0438\u00bb 1.5.3 \u0441 ModDB."

    invoke-direct {v0, v2}, Lru/stalker/anomaly/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v0

    .line 537
    :cond_8
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_9

    goto :goto_5

    :cond_9
    const-wide/32 v2, 0xc800000

    add-long/2addr v6, v2

    .line 538
    invoke-direct {v1, v6, v7}, Lru/stalker/anomaly/GameDownload;->checkSpace(J)V

    .line 539
    iget-object v2, v1, Lru/stalker/anomaly/GameDownload;->link:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->hashCode()I

    move-result v2

    invoke-static {v2}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "dl_7z_"

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    .line 541
    invoke-interface {v0}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const-wide/16 v5, 0x0

    :goto_4
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_a

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    move-object v3, v2

    check-cast v3, Lru/stalker/anomaly/SevenZip$Folder;

    .line 542
    iget v2, v3, Lru/stalker/anomaly/SevenZip$Folder;->index:I

    iget-wide v11, v3, Lru/stalker/anomaly/SevenZip$Folder;->packSize:J

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, "_"

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v4

    move-object/from16 v2, p1

    move-wide v7, v8

    .line 543
    invoke-direct/range {v1 .. v8}, Lru/stalker/anomaly/GameDownload;->unpackFolder(Lru/stalker/anomaly/GameDownload$Item;Lru/stalker/anomaly/SevenZip$Folder;Ljava/lang/String;JJ)V

    .line 544
    iget-object v2, v1, Lru/stalker/anomaly/GameDownload;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v2}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2, v4}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v2

    invoke-interface {v2}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 545
    iget-wide v2, v3, Lru/stalker/anomaly/SevenZip$Folder;->packSize:J

    add-long/2addr v5, v2

    move-wide v8, v7

    goto :goto_4

    :cond_a
    :goto_5
    return-void
.end method

.method private downloadFile(Lru/stalker/anomaly/GameDownload$Item;Ljava/io/File;JJ)J
    .locals 18
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p1

    .line 430
    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->length()J

    move-result-wide v1

    .line 431
    iget-wide v3, v0, Lru/stalker/anomaly/GameDownload$Item;->size:J

    const-wide/16 v5, 0x0

    cmp-long v3, v3, v5

    if-lez v3, :cond_0

    iget-wide v3, v0, Lru/stalker/anomaly/GameDownload$Item;->size:J

    cmp-long v3, v1, v3

    if-lez v3, :cond_0

    .line 433
    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->delete()Z

    move-wide v1, v5

    .line 436
    :cond_0
    iget-wide v3, v0, Lru/stalker/anomaly/GameDownload$Item;->size:J

    cmp-long v3, v3, v5

    if-lez v3, :cond_1

    iget-wide v3, v0, Lru/stalker/anomaly/GameDownload$Item;->size:J

    cmp-long v3, v1, v3

    if-nez v3, :cond_1

    return-wide v1

    .line 437
    :cond_1
    invoke-direct/range {p0 .. p1}, Lru/stalker/anomaly/GameDownload;->urlFor(Lru/stalker/anomaly/GameDownload$Item;)Ljava/lang/String;

    move-result-object v3

    move-object/from16 v7, p0

    invoke-direct {v7, v3, v1, v2}, Lru/stalker/anomaly/GameDownload;->open(Ljava/lang/String;J)Ljava/net/HttpURLConnection;

    move-result-object v3

    cmp-long v4, v1, v5

    const/4 v13, 0x0

    if-lez v4, :cond_2

    .line 438
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v4

    const/16 v8, 0xce

    if-ne v4, v8, :cond_2

    const/4 v4, 0x1

    goto :goto_0

    :cond_2
    move v4, v13

    :goto_0
    sub-long v14, p3, v1

    if-nez v4, :cond_3

    move-wide v1, v5

    .line 441
    :cond_3
    const-string v8, "Content-Type"

    invoke-static {v3, v8}, Lru/stalker/anomaly/GameDownload;->header(Ljava/net/HttpURLConnection;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v8

    const-string v9, "text/html"

    invoke-virtual {v8, v9}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v8

    if-nez v8, :cond_9

    const/high16 v8, 0x40000

    .line 445
    new-array v8, v8, [B

    .line 446
    :try_start_0
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v9
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_6

    :try_start_1
    new-instance v10, Ljava/io/FileOutputStream;

    move-object/from16 v11, p2

    invoke-direct {v10, v11, v4}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;Z)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_4

    .line 448
    :goto_1
    :try_start_2
    invoke-virtual {v9, v8}, Ljava/io/InputStream;->read([B)I

    move-result v4

    if-lez v4, :cond_4

    .line 449
    invoke-virtual {v10, v8, v13, v4}, Ljava/io/OutputStream;->write([BII)V

    int-to-long v11, v4

    add-long/2addr v1, v11

    move-object v4, v8

    .line 451
    iget-object v8, v0, Lru/stalker/anomaly/GameDownload$Item;->name:Ljava/lang/String;
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    move-object v11, v9

    move-object v12, v10

    add-long v9, v14, v1

    move-object/from16 v16, v11

    move-object/from16 v17, v12

    move-wide/from16 v11, p5

    :try_start_3
    invoke-direct/range {v7 .. v12}, Lru/stalker/anomaly/GameDownload;->progress(Ljava/lang/String;JJ)V

    .line 452
    invoke-direct/range {p0 .. p0}, Lru/stalker/anomaly/GameDownload;->check()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    move-object/from16 v7, p0

    move-object v8, v4

    move-object/from16 v9, v16

    move-object/from16 v10, v17

    goto :goto_1

    :catchall_0
    move-exception v0

    goto :goto_3

    :cond_4
    move-object/from16 v16, v9

    move-object/from16 v17, v10

    .line 454
    :try_start_4
    invoke-virtual/range {v17 .. v17}, Ljava/io/OutputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    if-eqz v16, :cond_5

    :try_start_5
    invoke-virtual/range {v16 .. v16}, Ljava/io/InputStream;->close()V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_6

    .line 455
    :cond_5
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 457
    iget-wide v3, v0, Lru/stalker/anomaly/GameDownload$Item;->size:J

    cmp-long v3, v3, v5

    if-lez v3, :cond_7

    iget-wide v3, v0, Lru/stalker/anomaly/GameDownload$Item;->size:J

    cmp-long v3, v1, v3

    if-nez v3, :cond_6

    goto :goto_2

    :cond_6
    new-instance v3, Ljava/io/IOException;

    iget-wide v4, v0, Lru/stalker/anomaly/GameDownload$Item;->size:J

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v6, "\u0444\u0430\u0439\u043b \u043e\u0431\u043e\u0440\u0432\u0430\u043b\u0441\u044f \u043d\u0430 "

    invoke-direct {v0, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, v1, v2}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " \u0438\u0437 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " \u0431\u0430\u0439\u0442"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v3

    :cond_7
    :goto_2
    return-wide v1

    :catchall_1
    move-exception v0

    goto :goto_5

    :catchall_2
    move-exception v0

    move-object/from16 v16, v9

    move-object/from16 v17, v10

    :goto_3
    move-object v1, v0

    .line 446
    :try_start_6
    invoke-virtual/range {v17 .. v17}, Ljava/io/OutputStream;->close()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_3

    goto :goto_4

    :catchall_3
    move-exception v0

    :try_start_7
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_4
    throw v1
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_1

    :catchall_4
    move-exception v0

    move-object/from16 v16, v9

    :goto_5
    move-object v1, v0

    if-eqz v16, :cond_8

    :try_start_8
    invoke-virtual/range {v16 .. v16}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_5

    goto :goto_6

    :catchall_5
    move-exception v0

    :try_start_9
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_8
    :goto_6
    throw v1
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_6

    :catchall_6
    move-exception v0

    .line 455
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 456
    throw v0

    .line 442
    :cond_9
    invoke-virtual {v3}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 443
    new-instance v1, Lru/stalker/anomaly/GameDownload$Fatal;

    iget-object v0, v0, Lru/stalker/anomaly/GameDownload$Item;->name:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u0412\u043c\u0435\u0441\u0442\u043e "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u0441\u0435\u0440\u0432\u0435\u0440 \u043e\u0442\u0434\u0430\u043b \u0432\u0435\u0431-\u0441\u0442\u0440\u0430\u043d\u0438\u0446\u0443. \u041f\u0440\u043e\u0432\u0435\u0440\u044c\u0442\u0435, \u0447\u0442\u043e \u0441\u0441\u044b\u043b\u043a\u0430 \u043e\u0442\u043a\u0440\u044b\u0442\u0430 \u0434\u043b\u044f \u0432\u0441\u0435\u0445."

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lru/stalker/anomaly/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v1
.end method

.method private downloadFolder(Ljava/util/List;)V
    .locals 19
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lru/stalker/anomaly/GameDownload$Item;",
            ">;)V"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v1, p0

    .line 386
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v0

    const-wide/16 v8, 0x0

    move-wide v2, v8

    move-wide v6, v2

    :goto_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lru/stalker/anomaly/GameDownload$Item;

    .line 387
    iget-wide v10, v4, Lru/stalker/anomaly/GameDownload$Item;->size:J

    cmp-long v5, v10, v8

    if-lez v5, :cond_0

    iget-wide v10, v4, Lru/stalker/anomaly/GameDownload$Item;->size:J

    add-long/2addr v6, v10

    .line 388
    :cond_0
    iget-object v5, v4, Lru/stalker/anomaly/GameDownload$Item;->name:Ljava/lang/String;

    invoke-direct {v1, v5}, Lru/stalker/anomaly/GameDownload;->target(Ljava/lang/String;)Ljava/io/File;

    move-result-object v5

    .line 389
    iget-wide v10, v4, Lru/stalker/anomaly/GameDownload$Item;->size:J

    cmp-long v10, v10, v8

    if-lez v10, :cond_1

    invoke-virtual {v5}, Ljava/io/File;->length()J

    move-result-wide v10

    iget-wide v12, v4, Lru/stalker/anomaly/GameDownload$Item;->size:J

    cmp-long v10, v10, v12

    if-nez v10, :cond_1

    iget-wide v4, v4, Lru/stalker/anomaly/GameDownload$Item;->size:J

    goto :goto_1

    .line 390
    :cond_1
    invoke-static {v5}, Lru/stalker/anomaly/GameDownload;->partOf(Ljava/io/File;)Ljava/io/File;

    move-result-object v4

    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v4

    invoke-static {v8, v9, v4, v5}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v4

    :goto_1
    add-long/2addr v2, v4

    goto :goto_0

    :cond_2
    const-wide v4, 0xdf8475800L

    cmp-long v0, v6, v4

    if-gtz v0, :cond_d

    cmp-long v0, v6, v8

    if-lez v0, :cond_3

    sub-long v4, v6, v2

    .line 399
    invoke-direct {v1, v4, v5}, Lru/stalker/anomaly/GameDownload;->checkSpace(J)V

    .line 400
    :cond_3
    invoke-interface/range {p1 .. p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v10

    :goto_2
    invoke-interface {v10}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_c

    invoke-interface {v10}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    move-object v4, v0

    check-cast v4, Lru/stalker/anomaly/GameDownload$Item;

    .line 401
    iget-object v0, v4, Lru/stalker/anomaly/GameDownload$Item;->name:Ljava/lang/String;

    invoke-direct {v1, v0}, Lru/stalker/anomaly/GameDownload;->target(Ljava/lang/String;)Ljava/io/File;

    move-result-object v11

    .line 402
    iget-wide v12, v4, Lru/stalker/anomaly/GameDownload$Item;->size:J

    cmp-long v0, v12, v8

    if-lez v0, :cond_4

    invoke-virtual {v11}, Ljava/io/File;->length()J

    move-result-wide v12

    iget-wide v14, v4, Lru/stalker/anomaly/GameDownload$Item;->size:J

    cmp-long v0, v12, v14

    if-nez v0, :cond_4

    goto :goto_2

    :cond_4
    move-wide v12, v2

    .line 403
    invoke-static {v11}, Lru/stalker/anomaly/GameDownload;->partOf(Ljava/io/File;)Ljava/io/File;

    move-result-object v3

    const/4 v14, 0x0

    move v15, v14

    move/from16 v16, v15

    .line 406
    :goto_3
    invoke-direct {v1}, Lru/stalker/anomaly/GameDownload;->check()V

    .line 407
    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v17

    move-object v2, v4

    move-wide v4, v12

    .line 409
    :try_start_0
    invoke-direct/range {v1 .. v7}, Lru/stalker/anomaly/GameDownload;->downloadFile(Lru/stalker/anomaly/GameDownload$Item;Ljava/io/File;JJ)J

    move-result-wide v12
    :try_end_0
    .catch Lru/stalker/anomaly/GameDownload$Cancelled; {:try_start_0 .. :try_end_0} :catch_2
    .catch Lru/stalker/anomaly/GameDownload$Fatal; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    sub-long v12, v12, v17

    add-long/2addr v4, v12

    .line 423
    invoke-virtual {v11}, Ljava/io/File;->exists()Z

    move-result v0

    if-eqz v0, :cond_6

    invoke-virtual {v11}, Ljava/io/File;->delete()Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_4

    :cond_5
    new-instance v0, Lru/stalker/anomaly/GameDownload$Fatal;

    invoke-static {v11}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0437\u0430\u043c\u0435\u043d\u0438\u0442\u044c "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lru/stalker/anomaly/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v0

    .line 424
    :cond_6
    :goto_4
    invoke-virtual {v3, v11}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v0

    if-eqz v0, :cond_7

    move-wide v2, v4

    goto :goto_2

    :cond_7
    new-instance v0, Lru/stalker/anomaly/GameDownload$Fatal;

    invoke-static {v11}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lru/stalker/anomaly/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v0

    :catch_0
    move-exception v0

    .line 414
    invoke-static {v0}, Lru/stalker/anomaly/GameDownload;->noSpace(Ljava/io/IOException;)Z

    move-result v12

    if-nez v12, :cond_b

    .line 415
    invoke-virtual {v3}, Ljava/io/File;->length()J

    move-result-wide v12

    sub-long v12, v12, v17

    add-long/2addr v4, v12

    const-wide/32 v17, 0x100000

    cmp-long v12, v12, v17

    if-lez v12, :cond_8

    move v12, v14

    move v15, v12

    goto :goto_5

    :cond_8
    move/from16 v12, v16

    .line 419
    :goto_5
    instance-of v13, v0, Lru/stalker/anomaly/GameDownload$HttpError;

    if-eqz v13, :cond_a

    move-object v13, v0

    check-cast v13, Lru/stalker/anomaly/GameDownload$HttpError;

    iget v8, v13, Lru/stalker/anomaly/GameDownload$HttpError;->code:I

    const/16 v9, 0x1f4

    if-lt v8, v9, :cond_a

    add-int/lit8 v15, v15, 0x1

    const/16 v8, 0x8

    if-ge v15, v8, :cond_9

    goto :goto_6

    :cond_9
    new-instance v0, Lru/stalker/anomaly/GameDownload$Fatal;

    iget v2, v13, Lru/stalker/anomaly/GameDownload$HttpError;->code:I

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u0414\u0438\u0441\u043a \u0440\u0430\u0437 \u0437\u0430 \u0440\u0430\u0437\u043e\u043c \u043e\u0442\u043a\u0430\u0437\u044b\u0432\u0430\u0435\u0442 \u0441 \u043e\u0434\u043d\u043e\u0433\u043e \u0438 \u0442\u043e\u0433\u043e \u0436\u0435 \u043c\u0435\u0441\u0442\u0430 (\u0441\u0435\u0440\u0432\u0435\u0440 \u043e\u0442\u0432\u0435\u0442\u0438\u043b "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, "). \u041f\u043e\u043f\u0440\u043e\u0431\u0443\u0439\u0442\u0435 \u043f\u043e\u0437\u0436\u0435 \u0438\u043b\u0438 \u043e\u043f\u0443\u0431\u043b\u0438\u043a\u0443\u0439\u0442\u0435 \u043a\u043e\u043f\u0438\u044e \u0438\u0433\u0440\u044b \u0437\u0430\u043d\u043e\u0432\u043e \u0438 \u0432\u0441\u0442\u0430\u0432\u044c\u0442\u0435 \u043d\u043e\u0432\u0443\u044e \u0441\u0441\u044b\u043b\u043a\u0443."

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lru/stalker/anomaly/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_a
    :goto_6
    add-int/lit8 v8, v12, 0x1

    .line 420
    invoke-direct {v1, v12, v0}, Lru/stalker/anomaly/GameDownload;->retryPause(ILjava/io/IOException;)V

    move-wide v12, v4

    move/from16 v16, v8

    const-wide/16 v8, 0x0

    move-object v4, v2

    goto/16 :goto_3

    .line 414
    :cond_b
    new-instance v0, Lru/stalker/anomaly/GameDownload$Fatal;

    const-string v2, "\u041d\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0435 \u0437\u0430\u043a\u043e\u043d\u0447\u0438\u043b\u043e\u0441\u044c \u043c\u0435\u0441\u0442\u043e. \u041e\u0441\u0432\u043e\u0431\u043e\u0434\u0438\u0442\u0435 \u043c\u0435\u0441\u0442\u043e \u0438 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0421\u043a\u0430\u0447\u0430\u0442\u044c\u00bb \u2014 \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u043f\u0440\u043e\u0434\u043e\u043b\u0436\u0438\u0442\u0441\u044f."

    invoke-direct {v0, v2}, Lru/stalker/anomaly/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v0

    :catch_1
    move-exception v0

    goto :goto_7

    :catch_2
    move-exception v0

    .line 412
    :goto_7
    throw v0

    :cond_c
    return-void

    .line 395
    :cond_d
    new-instance v0, Lru/stalker/anomaly/GameDownload$Fatal;

    sget-object v2, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    long-to-double v3, v6

    const-wide v5, 0x41cdcd6500000000L    # 1.0E9

    div-double/2addr v3, v5

    .line 397
    invoke-static {v3, v4}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v3

    filled-new-array {v3}, [Ljava/lang/Object;

    move-result-object v3

    .line 395
    const-string v4, "\u041f\u043e \u0441\u0441\u044b\u043b\u043a\u0435, \u043f\u043e\u0445\u043e\u0436\u0435, \u043d\u0435 \u043f\u0430\u043f\u043a\u0430 \u0438\u0433\u0440\u044b: \u0441\u0435\u0440\u0432\u0435\u0440 \u043d\u0430 \u043a\u0430\u0436\u0434\u044b\u0439 \u0444\u0430\u0439\u043b \u043f\u0430\u043f\u043a\u0438 db \u043e\u0442\u0432\u0435\u0447\u0430\u0435\u0442 \u043e\u0434\u043d\u0438\u043c \u0438 \u0442\u0435\u043c \u0436\u0435 \u0444\u0430\u0439\u043b\u043e\u043c (\u0432\u0441\u0435\u0433\u043e \u0432\u044b\u0448\u043b\u043e \u0431\u044b %.0f \u0413\u0411, \u0430 \u00ab\u0410\u043d\u043e\u043c\u0430\u043b\u0438\u044f\u00bb \u0432\u0435\u0441\u0438\u0442 \u043e\u043a\u043e\u043b\u043e 17 \u0413\u0411). \u0415\u0441\u043b\u0438 \u044d\u0442\u043e \u0441\u0441\u044b\u043b\u043a\u0430 \u043d\u0430 \u0430\u0440\u0445\u0438\u0432 .7z (\u043d\u0430\u043f\u0440\u0438\u043c\u0435\u0440, \u0437\u0435\u0440\u043a\u0430\u043b\u043e ModDB), \u0432\u0441\u0442\u0430\u0432\u044c\u0442\u0435 \u043f\u0440\u044f\u043c\u0443\u044e \u0441\u0441\u044b\u043b\u043a\u0443 \u043d\u0430 \u0441\u0430\u043c \u0444\u0430\u0439\u043b \u0430\u0440\u0445\u0438\u0432\u0430."

    invoke-static {v2, v4, v3}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v0, v2}, Lru/stalker/anomaly/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private downloadZip(Lru/stalker/anomaly/GameDownload$Item;)V
    .locals 13
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 464
    iget-object v0, p0, Lru/stalker/anomaly/GameDownload;->link:Ljava/lang/String;

    invoke-virtual {v0}, Ljava/lang/String;->hashCode()I

    move-result v0

    invoke-static {v0}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "dl_zip_offset_"

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 465
    iget-object v1, p0, Lru/stalker/anomaly/GameDownload;->prefs:Landroid/content/SharedPreferences;

    const-wide/16 v2, 0x0

    invoke-interface {v1, v0, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v4

    .line 467
    iget-wide v6, p1, Lru/stalker/anomaly/GameDownload$Item;->size:J

    cmp-long v1, v6, v2

    const-string v6, "_size"

    if-lez v1, :cond_0

    iget-object v1, p0, Lru/stalker/anomaly/GameDownload;->prefs:Landroid/content/SharedPreferences;

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iget-wide v8, p1, Lru/stalker/anomaly/GameDownload$Item;->size:J

    invoke-interface {v1, v7, v8, v9}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v7

    iget-wide v9, p1, Lru/stalker/anomaly/GameDownload$Item;->size:J

    cmp-long v1, v7, v9

    if-eqz v1, :cond_0

    move-wide v4, v2

    .line 468
    :cond_0
    iget-wide v7, p1, Lru/stalker/anomaly/GameDownload$Item;->size:J

    cmp-long v1, v7, v2

    if-lez v1, :cond_2

    .line 469
    iget-object v1, p0, Lru/stalker/anomaly/GameDownload;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    new-instance v7, Ljava/lang/StringBuilder;

    invoke-direct {v7}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v7, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v7}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iget-wide v8, p1, Lru/stalker/anomaly/GameDownload$Item;->size:J

    invoke-interface {v1, v7, v8, v9}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v1

    invoke-interface {v1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 471
    iget-wide v7, p1, Lru/stalker/anomaly/GameDownload$Item;->size:J

    sub-long/2addr v7, v4

    cmp-long v1, v4, v2

    if-nez v1, :cond_1

    invoke-direct {p0}, Lru/stalker/anomaly/GameDownload;->archiveBytes()J

    move-result-wide v9

    goto :goto_0

    :cond_1
    move-wide v9, v2

    :goto_0
    sub-long/2addr v7, v9

    const-wide v9, 0x401332c00L

    invoke-direct {p0}, Lru/stalker/anomaly/GameDownload;->archiveBytes()J

    move-result-wide v11

    sub-long/2addr v9, v11

    invoke-static {v7, v8, v9, v10}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v7

    invoke-direct {p0, v7, v8}, Lru/stalker/anomaly/GameDownload;->checkSpace(J)V

    :cond_2
    const/4 v1, 0x0

    move v7, v1

    move v8, v7

    .line 475
    :goto_1
    invoke-direct {p0}, Lru/stalker/anomaly/GameDownload;->check()V

    .line 477
    :try_start_0
    invoke-direct {p0, p1, v4, v5, v0}, Lru/stalker/anomaly/GameDownload;->streamZip(Lru/stalker/anomaly/GameDownload$Item;JLjava/lang/String;)V

    cmp-long v9, v4, v2

    if-lez v9, :cond_3

    .line 478
    iget-object v9, p0, Lru/stalker/anomaly/GameDownload;->dir:Ljava/io/File;

    invoke-static {v9}, Lru/stalker/anomaly/GameFiles;->archiveCount(Ljava/io/File;)I

    move-result v9

    sget v10, Lru/stalker/anomaly/GameFiles;->FULL_ARCHIVES:I

    if-ge v9, v10, :cond_3

    .line 480
    iget-object v9, p0, Lru/stalker/anomaly/GameDownload;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v9}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v9

    invoke-interface {v9, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v9

    invoke-interface {v9}, Landroid/content/SharedPreferences$Editor;->apply()V

    move-wide v4, v2

    goto :goto_1

    .line 484
    :cond_3
    iget-object v9, p0, Lru/stalker/anomaly/GameDownload;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v9}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v9

    invoke-interface {v9, v0}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v9

    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v10

    invoke-interface {v9, v10}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v9

    invoke-interface {v9}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_0
    .catch Lru/stalker/anomaly/GameDownload$Cancelled; {:try_start_0 .. :try_end_0} :catch_2
    .catch Lru/stalker/anomaly/GameDownload$Fatal; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    return-void

    :catch_0
    move-exception v9

    .line 489
    invoke-static {v9}, Lru/stalker/anomaly/GameDownload;->noSpace(Ljava/io/IOException;)Z

    move-result v10

    if-nez v10, :cond_7

    .line 490
    iget-object v10, p0, Lru/stalker/anomaly/GameDownload;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v10, v0, v2, v3}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v10

    cmp-long v4, v10, v4

    if-lez v4, :cond_4

    move v7, v1

    move v8, v7

    .line 493
    :cond_4
    instance-of v4, v9, Lru/stalker/anomaly/GameDownload$HttpError;

    if-eqz v4, :cond_6

    move-object v4, v9

    check-cast v4, Lru/stalker/anomaly/GameDownload$HttpError;

    iget v5, v4, Lru/stalker/anomaly/GameDownload$HttpError;->code:I

    const/16 v12, 0x1f4

    if-lt v5, v12, :cond_6

    add-int/lit8 v8, v8, 0x1

    const/16 v5, 0x8

    if-ge v8, v5, :cond_5

    goto :goto_2

    :cond_5
    new-instance p1, Lru/stalker/anomaly/GameDownload$Fatal;

    iget v0, v4, Lru/stalker/anomaly/GameDownload$HttpError;->code:I

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u0414\u0438\u0441\u043a \u0440\u0430\u0437 \u0437\u0430 \u0440\u0430\u0437\u043e\u043c \u043e\u0442\u043a\u0430\u0437\u044b\u0432\u0430\u0435\u0442 \u0441 \u043e\u0434\u043d\u043e\u0433\u043e \u0438 \u0442\u043e\u0433\u043e \u0436\u0435 \u043c\u0435\u0441\u0442\u0430 (\u0441\u0435\u0440\u0432\u0435\u0440 \u043e\u0442\u0432\u0435\u0442\u0438\u043b "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "). \u041f\u043e\u043f\u0440\u043e\u0431\u0443\u0439\u0442\u0435 \u043f\u043e\u0437\u0436\u0435 \u0438\u043b\u0438 \u043e\u043f\u0443\u0431\u043b\u0438\u043a\u0443\u0439\u0442\u0435 \u043a\u043e\u043f\u0438\u044e \u0438\u0433\u0440\u044b \u0437\u0430\u043d\u043e\u0432\u043e \u0438 \u0432\u0441\u0442\u0430\u0432\u044c\u0442\u0435 \u043d\u043e\u0432\u0443\u044e \u0441\u0441\u044b\u043b\u043a\u0443."

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p1, v0}, Lru/stalker/anomaly/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_6
    :goto_2
    add-int/lit8 v4, v7, 0x1

    .line 494
    invoke-direct {p0, v7, v9}, Lru/stalker/anomaly/GameDownload;->retryPause(ILjava/io/IOException;)V

    move v7, v4

    move-wide v4, v10

    goto/16 :goto_1

    .line 489
    :cond_7
    new-instance p1, Lru/stalker/anomaly/GameDownload$Fatal;

    const-string v0, "\u041d\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0435 \u0437\u0430\u043a\u043e\u043d\u0447\u0438\u043b\u043e\u0441\u044c \u043c\u0435\u0441\u0442\u043e. \u041e\u0441\u0432\u043e\u0431\u043e\u0434\u0438\u0442\u0435 \u043c\u0435\u0441\u0442\u043e \u0438 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0421\u043a\u0430\u0447\u0430\u0442\u044c\u00bb \u2014 \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u043f\u0440\u043e\u0434\u043e\u043b\u0436\u0438\u0442\u0441\u044f."

    invoke-direct {p1, v0}, Lru/stalker/anomaly/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw p1

    :catch_1
    move-exception p1

    goto :goto_3

    :catch_2
    move-exception p1

    .line 487
    :goto_3
    throw p1
.end method

.method private static enc(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    .line 1268
    :try_start_0
    const-string v0, "UTF-8"

    invoke-static {p0, v0}, Ljava/net/URLEncoder;->encode(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    return-object p0
.end method

.method private entryData(Lru/stalker/anomaly/GameDownload$Entry;Lru/stalker/anomaly/GameDownload$ZipStream;Ljava/io/OutputStream;Ljava/util/zip/CRC32;Ljava/lang/String;J)J
    .locals 24
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    const/high16 v4, 0x20000

    .line 985
    new-array v5, v4, [B

    .line 987
    iget v6, v0, Lru/stalker/anomaly/GameDownload$Entry;->method:I

    const-wide/16 v7, 0x0

    if-nez v6, :cond_0

    iget-wide v9, v0, Lru/stalker/anomaly/GameDownload$Entry;->csize:J

    cmp-long v6, v9, v7

    if-gez v6, :cond_0

    invoke-direct/range {p0 .. p7}, Lru/stalker/anomaly/GameDownload;->storedUntilDescriptor(Lru/stalker/anomaly/GameDownload$Entry;Lru/stalker/anomaly/GameDownload$ZipStream;Ljava/io/OutputStream;Ljava/util/zip/CRC32;Ljava/lang/String;J)J

    move-result-wide v0

    return-wide v0

    .line 988
    :cond_0
    iget v6, v0, Lru/stalker/anomaly/GameDownload$Entry;->method:I

    const-string v9, "\u0430\u0440\u0445\u0438\u0432 \u043e\u0431\u043e\u0440\u0432\u0430\u043b\u0441\u044f"

    const/4 v10, 0x0

    if-nez v6, :cond_4

    .line 989
    iget-wide v11, v0, Lru/stalker/anomaly/GameDownload$Entry;->csize:J

    move-wide v13, v7

    :goto_0
    cmp-long v0, v11, v7

    if-lez v0, :cond_3

    move-wide v15, v7

    int-to-long v7, v4

    .line 991
    invoke-static {v7, v8, v11, v12}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v6

    long-to-int v0, v6

    invoke-virtual {v1, v5, v10, v0}, Lru/stalker/anomaly/GameDownload$ZipStream;->read([BII)I

    move-result v0

    if-lez v0, :cond_2

    if-eqz v2, :cond_1

    .line 993
    invoke-virtual {v2, v5, v10, v0}, Ljava/io/OutputStream;->write([BII)V

    invoke-virtual {v3, v5, v10, v0}, Ljava/util/zip/CRC32;->update([BII)V

    :cond_1
    int-to-long v6, v0

    sub-long/2addr v11, v6

    add-long/2addr v13, v6

    .line 996
    iget-wide v6, v1, Lru/stalker/anomaly/GameDownload$ZipStream;->pos:J

    move-object/from16 v17, p0

    move-object/from16 v18, p5

    move-wide/from16 v21, p6

    move-wide/from16 v19, v6

    invoke-direct/range {v17 .. v22}, Lru/stalker/anomaly/GameDownload;->progress(Ljava/lang/String;JJ)V

    .line 997
    invoke-direct/range {p0 .. p0}, Lru/stalker/anomaly/GameDownload;->check()V

    move-wide v7, v15

    goto :goto_0

    .line 992
    :cond_2
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v9}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_3
    return-wide v13

    :cond_4
    move-wide v15, v7

    .line 1001
    new-instance v4, Ljava/util/zip/Inflater;

    const/4 v6, 0x1

    invoke-direct {v4, v6}, Ljava/util/zip/Inflater;-><init>(Z)V

    const/high16 v6, 0x10000

    .line 1002
    new-array v7, v6, [B

    move v8, v10

    move-wide v11, v15

    move-wide v13, v11

    .line 1006
    :goto_1
    :try_start_0
    invoke-virtual {v4}, Ljava/util/zip/Inflater;->finished()Z

    move-result v17

    if-nez v17, :cond_c

    .line 1007
    invoke-virtual {v4}, Ljava/util/zip/Inflater;->needsInput()Z

    move-result v17

    if-eqz v17, :cond_8

    move-wide/from16 v17, v11

    .line 1008
    iget-wide v10, v0, Lru/stalker/anomaly/GameDownload$Entry;->csize:J

    cmp-long v8, v10, v15

    if-ltz v8, :cond_5

    int-to-long v10, v6

    move-object/from16 v23, v7

    iget-wide v6, v0, Lru/stalker/anomaly/GameDownload$Entry;->csize:J

    sub-long v6, v6, v17

    invoke-static {v10, v11, v6, v7}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v6

    long-to-int v6, v6

    goto :goto_2

    :cond_5
    move-object/from16 v23, v7

    const/high16 v6, 0x10000

    :goto_2
    if-lez v6, :cond_7

    move-object/from16 v7, v23

    const/4 v8, 0x0

    .line 1010
    invoke-virtual {v1, v7, v8, v6}, Lru/stalker/anomaly/GameDownload$ZipStream;->read([BII)I

    move-result v6

    if-lez v6, :cond_6

    int-to-long v10, v6

    add-long v10, v17, v10

    .line 1014
    invoke-virtual {v4, v7, v8, v6}, Ljava/util/zip/Inflater;->setInput([BII)V

    move v8, v6

    goto :goto_3

    .line 1011
    :cond_6
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v9}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1009
    :cond_7
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u0441\u0436\u0430\u0442\u044b\u0435 \u0434\u0430\u043d\u043d\u044b\u0435 \u043a\u043e\u043d\u0447\u0438\u043b\u0438\u0441\u044c \u0440\u0430\u043d\u044c\u0448\u0435 \u0432\u0440\u0435\u043c\u0435\u043d\u0438"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :cond_8
    move-wide/from16 v17, v11

    move-wide/from16 v10, v17

    .line 1018
    :goto_3
    :try_start_1
    invoke-virtual {v4, v5}, Ljava/util/zip/Inflater;->inflate([B)I

    move-result v6
    :try_end_1
    .catch Ljava/util/zip/DataFormatException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-lez v6, :cond_9

    if-eqz v2, :cond_9

    const/4 v12, 0x0

    .line 1022
    :try_start_2
    invoke-virtual {v2, v5, v12, v6}, Ljava/io/OutputStream;->write([BII)V

    invoke-virtual {v3, v5, v12, v6}, Ljava/util/zip/CRC32;->update([BII)V

    :cond_9
    move-wide/from16 v17, v13

    int-to-long v12, v6

    add-long v13, v17, v12

    if-nez v6, :cond_b

    .line 1024
    invoke-virtual {v4}, Ljava/util/zip/Inflater;->needsDictionary()Z

    move-result v6

    if-nez v6, :cond_a

    goto :goto_4

    :cond_a
    new-instance v0, Lru/stalker/anomaly/GameDownload$Fatal;

    const-string v1, "\u0410\u0440\u0445\u0438\u0432 \u043f\u043e\u0432\u0440\u0435\u0436\u0434\u0451\u043d: \u043d\u0443\u0436\u0435\u043d \u0441\u043b\u043e\u0432\u0430\u0440\u044c"

    invoke-direct {v0, v1}, Lru/stalker/anomaly/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1025
    :cond_b
    :goto_4
    iget-wide v2, v1, Lru/stalker/anomaly/GameDownload$ZipStream;->pos:J

    move-object/from16 v17, p0

    move-object/from16 v18, p5

    move-wide/from16 v21, p6

    move-wide/from16 v19, v2

    invoke-direct/range {v17 .. v22}, Lru/stalker/anomaly/GameDownload;->progress(Ljava/lang/String;JJ)V

    .line 1026
    invoke-direct/range {p0 .. p0}, Lru/stalker/anomaly/GameDownload;->check()V

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    move-wide v11, v10

    const/high16 v6, 0x10000

    const/4 v10, 0x0

    goto/16 :goto_1

    :catch_0
    move-exception v0

    .line 1020
    new-instance v1, Lru/stalker/anomaly/GameDownload$Fatal;

    invoke-virtual {v0}, Ljava/util/zip/DataFormatException;->getMessage()Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u0410\u0440\u0445\u0438\u0432 \u043f\u043e\u0432\u0440\u0435\u0436\u0434\u0451\u043d: "

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lru/stalker/anomaly/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v1

    :cond_c
    move-wide/from16 v17, v13

    .line 1029
    invoke-virtual {v4}, Ljava/util/zip/Inflater;->getRemaining()I

    move-result v2

    if-lez v2, :cond_d

    sub-int/2addr v8, v2

    .line 1030
    invoke-virtual {v1, v7, v8, v2}, Lru/stalker/anomaly/GameDownload$ZipStream;->unread([BII)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1032
    :cond_d
    invoke-virtual {v4}, Ljava/util/zip/Inflater;->end()V

    .line 1034
    iget v2, v0, Lru/stalker/anomaly/GameDownload$Entry;->flags:I

    and-int/lit8 v2, v2, 0x8

    if-eqz v2, :cond_10

    .line 1035
    invoke-virtual {v1}, Lru/stalker/anomaly/GameDownload$ZipStream;->u32()J

    move-result-wide v2

    const-wide/32 v4, 0x8074b50

    cmp-long v4, v2, v4

    if-nez v4, :cond_e

    .line 1036
    invoke-virtual {v1}, Lru/stalker/anomaly/GameDownload$ZipStream;->u32()J

    move-result-wide v2

    .line 1037
    :cond_e
    iget-boolean v4, v0, Lru/stalker/anomaly/GameDownload$Entry;->zip64:Z

    if-eqz v4, :cond_f

    invoke-virtual {v1}, Lru/stalker/anomaly/GameDownload$ZipStream;->u64()J

    invoke-virtual {v1}, Lru/stalker/anomaly/GameDownload$ZipStream;->u64()J

    goto :goto_5

    :cond_f
    invoke-virtual {v1}, Lru/stalker/anomaly/GameDownload$ZipStream;->u32()J

    invoke-virtual {v1}, Lru/stalker/anomaly/GameDownload$ZipStream;->u32()J

    .line 1038
    :goto_5
    iput-wide v2, v0, Lru/stalker/anomaly/GameDownload$Entry;->crc:J

    move-wide/from16 v13, v17

    .line 1039
    iput-wide v13, v0, Lru/stalker/anomaly/GameDownload$Entry;->usize:J

    return-wide v13

    :cond_10
    move-wide/from16 v13, v17

    return-wide v13

    :catchall_0
    move-exception v0

    .line 1032
    invoke-virtual {v4}, Ljava/util/zip/Inflater;->end()V

    .line 1033
    throw v0
.end method

.method private static header(Ljava/net/HttpURLConnection;Ljava/lang/String;)Ljava/lang/String;
    .locals 0

    .line 1257
    invoke-virtual {p0, p1}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-nez p0, :cond_0

    .line 1258
    const-string p0, ""

    return-object p0

    :cond_0
    sget-object p1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, p1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static synthetic lambda$unpackFolder$1(Lru/stalker/anomaly/SevenZip$Entry;Lru/stalker/anomaly/SevenZip$Entry;)I
    .locals 2

    .line 609
    iget-wide v0, p0, Lru/stalker/anomaly/SevenZip$Entry;->offset:J

    iget-wide p0, p1, Lru/stalker/anomaly/SevenZip$Entry;->offset:J

    invoke-static {v0, v1, p0, p1}, Ljava/lang/Long;->compare(JJ)I

    move-result p0

    return p0
.end method

.method private static lastSegment(Ljava/lang/String;)Ljava/lang/String;
    .locals 1

    const/16 v0, 0x2f

    .line 1262
    invoke-virtual {p0, v0}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v0

    if-ltz v0, :cond_0

    add-int/lit8 v0, v0, 0x1

    .line 1263
    invoke-virtual {p0, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p0

    :cond_0
    return-object p0
.end method

.method private static le32([BI)J
    .locals 7

    .line 1087
    aget-byte v0, p0, p1

    int-to-long v0, v0

    const-wide/16 v2, 0xff

    and-long/2addr v0, v2

    add-int/lit8 v4, p1, 0x1

    aget-byte v4, p0, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x8

    shl-long/2addr v4, v6

    or-long/2addr v0, v4

    add-int/lit8 v4, p1, 0x2

    aget-byte v4, p0, v4

    int-to-long v4, v4

    and-long/2addr v4, v2

    const/16 v6, 0x10

    shl-long/2addr v4, v6

    or-long/2addr v0, v4

    add-int/lit8 p1, p1, 0x3

    aget-byte p0, p0, p1

    int-to-long p0, p0

    and-long/2addr p0, v2

    const/16 v2, 0x18

    shl-long/2addr p0, v2

    or-long/2addr p0, v0

    return-wide p0
.end method

.method private static le64([BI)J
    .locals 5

    const-wide/16 v0, 0x0

    const/4 v2, 0x7

    :goto_0
    if-ltz v2, :cond_0

    const/16 v3, 0x8

    shl-long/2addr v0, v3

    add-int v3, p1, v2

    .line 1276
    aget-byte v3, p0, v3

    and-int/lit16 v3, v3, 0xff

    int-to-long v3, v3

    or-long/2addr v0, v3

    add-int/lit8 v2, v2, -0x1

    goto :goto_0

    :cond_0
    return-wide v0
.end method

.method private static noSpace(Ljava/io/IOException;)Z
    .locals 1

    .line 1237
    invoke-virtual {p0}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    .line 1238
    const-string v0, "ENOSPC"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_1

    const-string v0, "No space left"

    invoke-virtual {p0, v0}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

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

.method static normalizeLink(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    if-nez p0, :cond_0

    .line 185
    const-string p0, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    .line 186
    :goto_0
    const-string v0, "(?i)https?://\\S+"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 187
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-virtual {v0}, Ljava/util/regex/Matcher;->group()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lru/stalker/anomaly/GameDownload;->trimLinkTail(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 188
    :cond_1
    const-string v0, "(?i)(?:^|\\s)((?:www\\.)?[a-z0-9-]+(?:\\.[a-z0-9-]+)*\\.[a-z]{2,}/\\S*)"

    invoke-static {v0}, Ljava/util/regex/Pattern;->compile(Ljava/lang/String;)Ljava/util/regex/Pattern;

    move-result-object v0

    invoke-virtual {v0, p0}, Ljava/util/regex/Pattern;->matcher(Ljava/lang/CharSequence;)Ljava/util/regex/Matcher;

    move-result-object v0

    .line 189
    invoke-virtual {v0}, Ljava/util/regex/Matcher;->find()Z

    move-result v1

    if-eqz v1, :cond_2

    const/4 p0, 0x1

    invoke-virtual {v0, p0}, Ljava/util/regex/Matcher;->group(I)Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lru/stalker/anomaly/GameDownload;->trimLinkTail(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "https://"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    :cond_2
    return-object p0
.end method

.method private open(Ljava/lang/String;J)Ljava/net/HttpURLConnection;
    .locals 2
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    cmp-long v0, p2, v0

    if-lez v0, :cond_0

    .line 1131
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "bytes="

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string p2, "-"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_0

    :cond_0
    const/4 p2, 0x0

    :goto_0
    invoke-direct {p0, p1, p2}, Lru/stalker/anomaly/GameDownload;->open(Ljava/lang/String;Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object p1

    return-object p1
.end method

.method private open(Ljava/lang/String;Ljava/lang/String;)Ljava/net/HttpURLConnection;
    .locals 8
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1141
    iget v0, p0, Lru/stalker/anomaly/GameDownload;->siteFails:I

    const-string v1, "https://stalker-mobile.ru/files/"

    const/4 v2, 0x3

    if-lt v0, v2, :cond_0

    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_0

    const/16 v0, 0x20

    invoke-virtual {p1, v0}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object p1

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v3, "http://64.188.91.228/files/"

    invoke-direct {v0, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    :cond_0
    const/4 v0, 0x0

    move v3, v0

    :goto_0
    const/16 v4, 0xa

    if-ge v3, v4, :cond_10

    .line 1143
    invoke-direct {p0}, Lru/stalker/anomaly/GameDownload;->check()V

    .line 1144
    invoke-static {p1}, Lru/stalker/anomaly/Channel;->open(Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object v4

    .line 1145
    invoke-virtual {v4, v0}, Ljava/net/HttpURLConnection;->setInstanceFollowRedirects(Z)V

    const/16 v5, 0x4e20

    .line 1146
    invoke-virtual {v4, v5}, Ljava/net/HttpURLConnection;->setConnectTimeout(I)V

    const v5, 0xea60

    .line 1147
    invoke-virtual {v4, v5}, Ljava/net/HttpURLConnection;->setReadTimeout(I)V

    .line 1148
    const-string v5, "User-Agent"

    const-string v6, "Mozilla/5.0 (Linux; Android) StalkerMobile"

    invoke-virtual {v4, v5, v6}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1149
    const-string v5, "Accept-Encoding"

    const-string v6, "identity"

    invoke-virtual {v4, v5, v6}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    if-eqz p2, :cond_1

    .line 1150
    const-string v5, "Range"

    invoke-virtual {v4, v5, p2}, Ljava/net/HttpURLConnection;->setRequestProperty(Ljava/lang/String;Ljava/lang/String;)V

    .line 1151
    :cond_1
    iput-object v4, p0, Lru/stalker/anomaly/GameDownload;->active:Ljava/net/HttpURLConnection;

    .line 1154
    :try_start_0
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v5
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    .line 1161
    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_2

    iput v0, p0, Lru/stalker/anomaly/GameDownload;->siteFails:I

    :cond_2
    const/16 v6, 0x12c

    const/16 v7, 0x190

    if-lt v5, v6, :cond_4

    if-ge v5, v7, :cond_4

    const/16 v6, 0x130

    if-eq v5, v6, :cond_4

    .line 1163
    const-string v5, "Location"

    invoke-virtual {v4, v5}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    .line 1164
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V

    if-eqz v5, :cond_3

    .line 1166
    new-instance v4, Ljava/net/URL;

    new-instance v6, Ljava/net/URL;

    invoke-direct {v6, p1}, Ljava/net/URL;-><init>(Ljava/lang/String;)V

    invoke-direct {v4, v6, v5}, Ljava/net/URL;-><init>(Ljava/net/URL;Ljava/lang/String;)V

    invoke-virtual {v4}, Ljava/net/URL;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    .line 1165
    :cond_3
    new-instance p1, Ljava/io/IOException;

    const-string p2, "\u043f\u0435\u0440\u0435\u0430\u0434\u0440\u0435\u0441\u0430\u0446\u0438\u044f \u0431\u0435\u0437 \u0430\u0434\u0440\u0435\u0441\u0430"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_4
    const/16 v6, 0x1a0

    if-ne v5, v6, :cond_5

    if-eqz p2, :cond_5

    .line 1170
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V

    const/4 p2, 0x0

    :goto_1
    add-int/lit8 v3, v3, 0x1

    goto :goto_0

    :cond_5
    if-lt v5, v7, :cond_e

    .line 1175
    invoke-virtual {v4}, Ljava/net/HttpURLConnection;->disconnect()V

    const/16 p2, 0x1ad

    if-ne v5, p2, :cond_7

    .line 1176
    const-string p2, "https://cloud-api.yandex.net/v1/disk/public/resources"

    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p2

    if-nez p2, :cond_6

    goto :goto_2

    .line 1177
    :cond_6
    new-instance p1, Lru/stalker/anomaly/GameDownload$Fatal;

    const-string p2, "\u042f\u043d\u0434\u0435\u043a\u0441 \u0414\u0438\u0441\u043a \u0438\u0441\u0447\u0435\u0440\u043f\u0430\u043b \u043b\u0438\u043c\u0438\u0442 \u0441\u043a\u0430\u0447\u0438\u0432\u0430\u043d\u0438\u0439 \u043f\u043e \u044d\u0442\u043e\u0439 \u0441\u0441\u044b\u043b\u043a\u0435 \u043d\u0430 \u0441\u0435\u0433\u043e\u0434\u043d\u044f. \u041f\u043e\u043f\u0440\u043e\u0431\u0443\u0439\u0442\u0435 \u0437\u0430\u0432\u0442\u0440\u0430 \u0438\u043b\u0438 \u043e\u043f\u0443\u0431\u043b\u0438\u043a\u0443\u0439\u0442\u0435 \u043a\u043e\u043f\u0438\u044e \u0437\u0430\u043d\u043e\u0432\u043e (\u043d\u043e\u0432\u0430\u044f \u0441\u0441\u044b\u043b\u043a\u0430)."

    invoke-direct {p1, p2}, Lru/stalker/anomaly/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_7
    :goto_2
    const/16 p2, 0x194

    const/16 v0, 0x19a

    if-eq v5, v0, :cond_8

    if-ne v5, p2, :cond_9

    .line 1181
    :cond_8
    const-string v1, "stalker-mobile.ru/files/anomaly/"

    invoke-virtual {p1, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_d

    :cond_9
    if-eq v5, p2, :cond_b

    const/16 p2, 0x193

    if-eq v5, p2, :cond_b

    const/16 p2, 0x191

    if-eq v5, p2, :cond_b

    if-ne v5, v0, :cond_a

    goto :goto_3

    .line 1189
    :cond_a
    new-instance p2, Lru/stalker/anomaly/GameDownload$HttpError;

    invoke-direct {p2, v5, p1}, Lru/stalker/anomaly/GameDownload$HttpError;-><init>(ILjava/lang/String;)V

    throw p2

    .line 1185
    :cond_b
    :goto_3
    new-instance p2, Lru/stalker/anomaly/GameDownload$HttpError;

    invoke-direct {p2, v5, p1}, Lru/stalker/anomaly/GameDownload$HttpError;-><init>(ILjava/lang/String;)V

    .line 1186
    iget-object p1, p0, Lru/stalker/anomaly/GameDownload;->yandexKey:Ljava/lang/String;

    if-nez p1, :cond_c

    new-instance p1, Lru/stalker/anomaly/GameDownload$Fatal;

    new-instance p2, Ljava/lang/StringBuilder;

    const-string v0, "\u0424\u0430\u0439\u043b \u043d\u0435\u0434\u043e\u0441\u0442\u0443\u043f\u0435\u043d \u043f\u043e \u0441\u0441\u044b\u043b\u043a\u0435 (\u0441\u0435\u0440\u0432\u0435\u0440 \u043e\u0442\u0432\u0435\u0442\u0438\u043b "

    invoke-direct {p2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, v5}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, ")."

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lru/stalker/anomaly/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1187
    :cond_c
    throw p2

    .line 1182
    :cond_d
    new-instance p1, Lru/stalker/anomaly/GameDownload$Fatal;

    const-string p2, "\u0410\u0440\u0445\u0438\u0432 \u0441 \u043d\u0430\u0448\u0435\u0433\u043e \u0441\u0435\u0440\u0432\u0435\u0440\u0430 \u0431\u043e\u043b\u044c\u0448\u0435 \u043d\u0435 \u0440\u0430\u0437\u0434\u0430\u0451\u0442\u0441\u044f. \u0412\u0441\u0442\u0430\u0432\u044c\u0442\u0435 \u0441\u0441\u044b\u043b\u043a\u0443 \u043d\u0430 \u0441\u0432\u043e\u044e \u043a\u043e\u043f\u0438\u044e \u0438\u0433\u0440\u044b: \u0430\u0440\u0445\u0438\u0432 .7z \u0438\u043b\u0438 .zip, \u043f\u0430\u043f\u043a\u0443 \u043d\u0430 \u042f\u043d\u0434\u0435\u043a\u0441 \u0414\u0438\u0441\u043a\u0435 \u0438\u043b\u0438 \u043d\u0430 \u0441\u0432\u043e\u0451\u043c \u0441\u0435\u0440\u0432\u0435\u0440\u0435. \u0418\u043b\u0438 \u0432\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u00ab\u041e\u0442 \u0438\u0433\u0440\u043e\u043a\u043e\u0432\u00bb. \u041d\u0430\u043f\u0440\u0438\u043c\u0435\u0440, Anomaly 1.5.3 \u0441 ModDB (\u0430\u0440\u0445\u0438\u0432 .7z) \u2014 \u0438\u043b\u0438 \u0443\u043a\u0430\u0436\u0438\u0442\u0435 \u043f\u0430\u043f\u043a\u0443 \u0441 \u0443\u0436\u0435 \u0441\u043a\u0430\u0447\u0430\u043d\u043d\u043e\u0439 \u0438\u0433\u0440\u043e\u0439."

    invoke-direct {p1, p2}, Lru/stalker/anomaly/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw p1

    :cond_e
    return-object v4

    :catch_0
    move-exception p2

    .line 1156
    invoke-direct {p0}, Lru/stalker/anomaly/GameDownload;->check()V

    .line 1157
    invoke-virtual {p1, v1}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-eqz p1, :cond_f

    iget p1, p0, Lru/stalker/anomaly/GameDownload;->siteFails:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lru/stalker/anomaly/GameDownload;->siteFails:I

    if-ne p1, v2, :cond_f

    .line 1158
    iget-object p1, p0, Lru/stalker/anomaly/GameDownload;->ui:Lru/stalker/anomaly/GameDownload$Listener;

    const-string v0, "\u0421\u0430\u0439\u0442 \u043d\u0435 \u043e\u0442\u0432\u0435\u0447\u0430\u0435\u0442 \u2014 \u043a\u0430\u0447\u0430\u044e \u0441 \u0437\u0430\u043f\u0430\u0441\u043d\u043e\u0433\u043e \u0430\u0434\u0440\u0435\u0441\u0430 \u0441\u0435\u0440\u0432\u0435\u0440\u0430\u2026"

    invoke-interface {p1, v0}, Lru/stalker/anomaly/GameDownload$Listener;->onStatus(Ljava/lang/String;)V

    .line 1159
    :cond_f
    throw p2

    .line 1193
    :cond_10
    new-instance p1, Ljava/io/IOException;

    const-string p2, "\u0441\u043b\u0438\u0448\u043a\u043e\u043c \u043c\u043d\u043e\u0433\u043e \u043f\u0435\u0440\u0435\u0430\u0434\u0440\u0435\u0441\u0430\u0446\u0438\u0439"

    invoke-direct {p1, p2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private optionalSize(Ljava/lang/String;)J
    .locals 6

    const-wide/16 v0, -0x1

    const/4 v2, 0x0

    .line 370
    :try_start_0
    const-string v3, "bytes=0-0"

    invoke-direct {p0, p1, v3}, Lru/stalker/anomaly/GameDownload;->open(Ljava/lang/String;Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object v2

    .line 371
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p1
    :try_end_0
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 v3, 0xc8

    const/16 v4, 0xce

    if-eq p1, v3, :cond_1

    if-eq p1, v4, :cond_1

    if-eqz v2, :cond_0

    .line 378
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_0
    return-wide v0

    .line 373
    :cond_1
    :try_start_1
    const-string v3, "Content-Type"

    invoke-static {v2, v3}, Lru/stalker/anomaly/GameDownload;->header(Ljava/net/HttpURLConnection;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    const-string v5, "text/html"

    invoke-virtual {v3, v5}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v3
    :try_end_1
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz v3, :cond_3

    if-eqz v2, :cond_2

    .line 378
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_2
    return-wide v0

    :cond_3
    if-ne p1, v4, :cond_4

    const-wide/16 v3, 0x0

    .line 374
    :try_start_2
    invoke-static {v2, v3, v4}, Lru/stalker/anomaly/GameDownload;->totalLength(Ljava/net/HttpURLConnection;J)J

    move-result-wide v0

    goto :goto_0

    :cond_4
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->getContentLengthLong()J

    move-result-wide v0
    :try_end_2
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :goto_0
    if-eqz v2, :cond_5

    .line 378
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_5
    return-wide v0

    :catchall_0
    move-exception p1

    if-eqz v2, :cond_6

    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 379
    :cond_6
    throw p1

    :catch_0
    if-eqz v2, :cond_7

    .line 378
    invoke-virtual {v2}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_7
    return-wide v0
.end method

.method private static partOf(Ljava/io/File;)Ljava/io/File;
    .locals 4

    .line 141
    new-instance v0, Ljava/io/File;

    invoke-virtual {p0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object v1

    invoke-virtual {p0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, ".download_"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-direct {v0, v1, p0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private progress(Ljava/lang/String;JJ)V
    .locals 9

    .line 1250
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    .line 1251
    iget-wide v2, p0, Lru/stalker/anomaly/GameDownload;->lastReport:J

    sub-long v2, v0, v2

    const-wide/16 v4, 0xfa

    cmp-long v2, v2, v4

    if-gez v2, :cond_0

    return-void

    .line 1252
    :cond_0
    iput-wide v0, p0, Lru/stalker/anomaly/GameDownload;->lastReport:J

    .line 1253
    iget-object v3, p0, Lru/stalker/anomaly/GameDownload;->ui:Lru/stalker/anomaly/GameDownload$Listener;

    move-object v4, p1

    move-wide v5, p2

    move-wide v7, p4

    invoke-interface/range {v3 .. v8}, Lru/stalker/anomaly/GameDownload$Listener;->onProgress(Ljava/lang/String;JJ)V

    return-void
.end method

.method private rangeStream(Ljava/lang/String;JJ)Ljava/io/InputStream;
    .locals 7
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    add-long v0, p2, p4

    const-wide/16 v2, 0x1

    sub-long/2addr v0, v2

    .line 551
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "bytes="

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2, p3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v3, "-"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0, v1}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, p1, v0}, Lru/stalker/anomaly/GameDownload;->open(Ljava/lang/String;Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object v6

    .line 552
    invoke-virtual {v6}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p1

    const/16 v0, 0xce

    if-eq p1, v0, :cond_1

    const-wide/16 v0, 0x0

    cmp-long p1, p2, v0

    if-gtz p1, :cond_0

    goto :goto_0

    .line 553
    :cond_0
    invoke-virtual {v6}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 554
    new-instance p1, Lru/stalker/anomaly/GameDownload$Fatal;

    const-string p2, "\u0421\u0435\u0440\u0432\u0435\u0440 \u0441 \u0430\u0440\u0445\u0438\u0432\u043e\u043c \u043d\u0435 \u0443\u043c\u0435\u0435\u0442 \u043e\u0442\u0434\u0430\u0432\u0430\u0442\u044c \u0447\u0430\u0441\u0442\u044c \u0444\u0430\u0439\u043b\u0430 \u2014 7z \u0442\u0430\u043a \u043d\u0435 \u0441\u043a\u0430\u0447\u0430\u0442\u044c. \u041d\u0443\u0436\u043d\u0430 \u0434\u0440\u0443\u0433\u0430\u044f \u0441\u0441\u044b\u043b\u043a\u0430."

    invoke-direct {p1, p2}, Lru/stalker/anomaly/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw p1

    .line 556
    :cond_1
    :goto_0
    const-string p1, "Content-Type"

    invoke-static {v6, p1}, Lru/stalker/anomaly/GameDownload;->header(Ljava/net/HttpURLConnection;Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    const-string p2, "text/html"

    invoke-virtual {p1, p2}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result p1

    if-nez p1, :cond_2

    .line 560
    invoke-virtual {v6}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v5

    .line 561
    new-instance v1, Lru/stalker/anomaly/GameDownload$1;

    move-object v2, p0

    move-wide v3, p4

    invoke-direct/range {v1 .. v6}, Lru/stalker/anomaly/GameDownload$1;-><init>(Lru/stalker/anomaly/GameDownload;JLjava/io/InputStream;Ljava/net/HttpURLConnection;)V

    return-object v1

    .line 557
    :cond_2
    invoke-virtual {v6}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 558
    new-instance p1, Lru/stalker/anomaly/GameDownload$Fatal;

    const-string p2, "\u0412\u043c\u0435\u0441\u0442\u043e \u0430\u0440\u0445\u0438\u0432\u0430 \u043f\u0440\u0438\u0448\u043b\u0430 \u0432\u0435\u0431-\u0441\u0442\u0440\u0430\u043d\u0438\u0446\u0430. \u041d\u0443\u0436\u043d\u0430 \u043f\u0440\u044f\u043c\u0430\u044f \u0441\u0441\u044b\u043b\u043a\u0430 \u043d\u0430 \u0444\u0430\u0439\u043b .7z."

    invoke-direct {p1, p2}, Lru/stalker/anomaly/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private static readAll(Ljava/io/InputStream;)[B
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1281
    new-instance v0, Ljava/io/ByteArrayOutputStream;

    invoke-direct {v0}, Ljava/io/ByteArrayOutputStream;-><init>()V

    const/16 v1, 0x4000

    .line 1282
    new-array v1, v1, [B

    .line 1284
    :goto_0
    invoke-virtual {p0, v1}, Ljava/io/InputStream;->read([B)I

    move-result v2

    if-lez v2, :cond_0

    const/4 v3, 0x0

    invoke-virtual {v0, v1, v3, v2}, Ljava/io/ByteArrayOutputStream;->write([BII)V

    goto :goto_0

    .line 1285
    :cond_0
    invoke-virtual {v0}, Ljava/io/ByteArrayOutputStream;->toByteArray()[B

    move-result-object p0

    return-object p0
.end method

.method private static readLocalHeader(Lru/stalker/anomaly/GameDownload$ZipStream;)Lru/stalker/anomaly/GameDownload$Entry;
    .locals 10
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 943
    invoke-virtual {p0}, Lru/stalker/anomaly/GameDownload$ZipStream;->u32()J

    move-result-wide v0

    const-wide/32 v2, 0x2014b50    # 1.6619997E-316

    cmp-long v2, v0, v2

    const/4 v3, 0x0

    if-eqz v2, :cond_a

    const-wide/32 v4, 0x6054b50

    cmp-long v2, v0, v4

    if-eqz v2, :cond_a

    const-wide/32 v4, 0x6064b50

    cmp-long v2, v0, v4

    if-nez v2, :cond_0

    goto/16 :goto_4

    :cond_0
    const-wide/32 v4, 0x4034b50

    cmp-long v0, v0, v4

    if-nez v0, :cond_9

    .line 946
    invoke-virtual {p0}, Lru/stalker/anomaly/GameDownload$ZipStream;->u16()I

    .line 947
    new-instance v0, Lru/stalker/anomaly/GameDownload$Entry;

    invoke-direct {v0, v3}, Lru/stalker/anomaly/GameDownload$Entry;-><init>(Lru/stalker/anomaly/GameDownload-IA;)V

    .line 948
    invoke-virtual {p0}, Lru/stalker/anomaly/GameDownload$ZipStream;->u16()I

    move-result v1

    iput v1, v0, Lru/stalker/anomaly/GameDownload$Entry;->flags:I

    .line 949
    invoke-virtual {p0}, Lru/stalker/anomaly/GameDownload$ZipStream;->u16()I

    move-result v1

    iput v1, v0, Lru/stalker/anomaly/GameDownload$Entry;->method:I

    .line 950
    invoke-virtual {p0}, Lru/stalker/anomaly/GameDownload$ZipStream;->u32()J

    .line 951
    invoke-virtual {p0}, Lru/stalker/anomaly/GameDownload$ZipStream;->u32()J

    move-result-wide v1

    iput-wide v1, v0, Lru/stalker/anomaly/GameDownload$Entry;->crc:J

    .line 952
    invoke-virtual {p0}, Lru/stalker/anomaly/GameDownload$ZipStream;->u32()J

    move-result-wide v1

    iput-wide v1, v0, Lru/stalker/anomaly/GameDownload$Entry;->csize:J

    .line 953
    invoke-virtual {p0}, Lru/stalker/anomaly/GameDownload$ZipStream;->u32()J

    move-result-wide v1

    iput-wide v1, v0, Lru/stalker/anomaly/GameDownload$Entry;->usize:J

    .line 954
    invoke-virtual {p0}, Lru/stalker/anomaly/GameDownload$ZipStream;->u16()I

    move-result v1

    invoke-virtual {p0}, Lru/stalker/anomaly/GameDownload$ZipStream;->u16()I

    move-result v2

    .line 955
    invoke-virtual {p0, v1}, Lru/stalker/anomaly/GameDownload$ZipStream;->bytes(I)[B

    move-result-object v1

    .line 956
    new-instance v3, Ljava/lang/String;

    iget v4, v0, Lru/stalker/anomaly/GameDownload$Entry;->flags:I

    and-int/lit16 v4, v4, 0x800

    if-eqz v4, :cond_1

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    goto :goto_0

    :cond_1
    sget-object v4, Ljava/nio/charset/StandardCharsets;->ISO_8859_1:Ljava/nio/charset/Charset;

    :goto_0
    invoke-direct {v3, v1, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    const/16 v1, 0x5c

    const/16 v4, 0x2f

    invoke-virtual {v3, v1, v4}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v1

    iput-object v1, v0, Lru/stalker/anomaly/GameDownload$Entry;->name:Ljava/lang/String;

    .line 957
    invoke-virtual {p0, v2}, Lru/stalker/anomaly/GameDownload$ZipStream;->bytes(I)[B

    move-result-object p0

    const/4 v1, 0x0

    :goto_1
    add-int/lit8 v2, v1, 0x4

    .line 958
    array-length v3, p0

    const/4 v4, 0x1

    const/16 v5, 0x8

    if-gt v2, v3, :cond_4

    .line 959
    aget-byte v3, p0, v1

    and-int/lit16 v3, v3, 0xff

    add-int/lit8 v6, v1, 0x1

    aget-byte v6, p0, v6

    and-int/lit16 v6, v6, 0xff

    shl-int/2addr v6, v5

    or-int/2addr v3, v6

    add-int/lit8 v6, v1, 0x2

    aget-byte v6, p0, v6

    and-int/lit16 v6, v6, 0xff

    add-int/lit8 v7, v1, 0x3

    aget-byte v7, p0, v7

    and-int/lit16 v7, v7, 0xff

    shl-int/lit8 v5, v7, 0x8

    or-int/2addr v5, v6

    if-ne v3, v4, :cond_3

    .line 961
    iput-boolean v4, v0, Lru/stalker/anomaly/GameDownload$Entry;->zip64:Z

    .line 963
    iget-wide v3, v0, Lru/stalker/anomaly/GameDownload$Entry;->usize:J

    const-wide v6, 0xffffffffL

    cmp-long v3, v3, v6

    if-nez v3, :cond_2

    add-int/lit8 v3, v1, 0xc

    add-int v4, v2, v5

    if-gt v3, v4, :cond_2

    invoke-static {p0, v2}, Lru/stalker/anomaly/GameDownload;->le64([BI)J

    move-result-wide v8

    iput-wide v8, v0, Lru/stalker/anomaly/GameDownload$Entry;->usize:J

    goto :goto_2

    :cond_2
    move v3, v2

    .line 964
    :goto_2
    iget-wide v8, v0, Lru/stalker/anomaly/GameDownload$Entry;->csize:J

    cmp-long v4, v8, v6

    if-nez v4, :cond_3

    add-int/lit8 v4, v3, 0x8

    add-int/2addr v2, v5

    if-gt v4, v2, :cond_3

    invoke-static {p0, v3}, Lru/stalker/anomaly/GameDownload;->le64([BI)J

    move-result-wide v2

    iput-wide v2, v0, Lru/stalker/anomaly/GameDownload$Entry;->csize:J

    :cond_3
    add-int/lit8 v5, v5, 0x4

    add-int/2addr v1, v5

    goto :goto_1

    .line 968
    :cond_4
    iget p0, v0, Lru/stalker/anomaly/GameDownload$Entry;->flags:I

    and-int/2addr p0, v4

    if-nez p0, :cond_8

    .line 969
    iget p0, v0, Lru/stalker/anomaly/GameDownload$Entry;->method:I

    if-eqz p0, :cond_6

    iget p0, v0, Lru/stalker/anomaly/GameDownload$Entry;->method:I

    if-ne p0, v5, :cond_5

    goto :goto_3

    .line 970
    :cond_5
    new-instance p0, Lru/stalker/anomaly/GameDownload$Fatal;

    iget v0, v0, Lru/stalker/anomaly/GameDownload$Entry;->method:I

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u0410\u0440\u0445\u0438\u0432 \u0441\u0436\u0430\u0442 \u043d\u0435\u043f\u043e\u0434\u0434\u0435\u0440\u0436\u0438\u0432\u0430\u0435\u043c\u044b\u043c \u0441\u043f\u043e\u0441\u043e\u0431\u043e\u043c ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v0, "). \u041f\u0435\u0440\u0435\u0441\u043e\u0431\u0435\u0440\u0438\u0442\u0435 \u0435\u0433\u043e \u043a\u0430\u043a \u043e\u0431\u044b\u0447\u043d\u044b\u0439 zip (\u0432 7-Zip: \u0444\u043e\u0440\u043c\u0430\u0442 zip, \u043c\u0435\u0442\u043e\u0434 Deflate)."

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lru/stalker/anomaly/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw p0

    .line 973
    :cond_6
    :goto_3
    iget p0, v0, Lru/stalker/anomaly/GameDownload$Entry;->flags:I

    and-int/2addr p0, v5

    if-eqz p0, :cond_7

    const-wide/16 v1, -0x1

    .line 976
    iput-wide v1, v0, Lru/stalker/anomaly/GameDownload$Entry;->csize:J

    .line 977
    iput-wide v1, v0, Lru/stalker/anomaly/GameDownload$Entry;->usize:J

    const-wide/16 v1, 0x0

    .line 978
    iput-wide v1, v0, Lru/stalker/anomaly/GameDownload$Entry;->crc:J

    :cond_7
    return-object v0

    .line 968
    :cond_8
    new-instance p0, Lru/stalker/anomaly/GameDownload$Fatal;

    const-string v0, "\u0410\u0440\u0445\u0438\u0432 \u0441 \u043f\u0430\u0440\u043e\u043b\u0435\u043c \u043d\u0435 \u043f\u043e\u0434\u0445\u043e\u0434\u0438\u0442. \u041d\u0443\u0436\u0435\u043d \u043e\u0431\u044b\u0447\u043d\u044b\u0439 zip \u0431\u0435\u0437 \u043f\u0430\u0440\u043e\u043b\u044f."

    invoke-direct {p0, v0}, Lru/stalker/anomaly/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw p0

    .line 945
    :cond_9
    new-instance p0, Lru/stalker/anomaly/GameDownload$Fatal;

    const-string v0, "\u042d\u0442\u043e \u043d\u0435 zip-\u0430\u0440\u0445\u0438\u0432 (\u0438\u043b\u0438 \u043e\u043d \u043f\u043e\u0432\u0440\u0435\u0436\u0434\u0451\u043d). \u041d\u0443\u0436\u0435\u043d \u043e\u0431\u044b\u0447\u043d\u044b\u0439 zip."

    invoke-direct {p0, v0}, Lru/stalker/anomaly/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw p0

    :cond_a
    :goto_4
    return-object v3
.end method

.method private remoteSize(Ljava/lang/String;)J
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-string v0, "\u041f\u043e \u0430\u0434\u0440\u0435\u0441\u0443 "

    .line 1198
    const-string v1, "bytes=0-0"

    invoke-direct {p0, p1, v1}, Lru/stalker/anomaly/GameDownload;->open(Ljava/lang/String;Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object v1

    .line 1200
    :try_start_0
    const-string v2, "Content-Type"

    invoke-static {v1, v2}, Lru/stalker/anomaly/GameDownload;->header(Ljava/net/HttpURLConnection;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "text/html"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1

    .line 1201
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result p1

    const/16 v0, 0xce

    if-ne p1, v0, :cond_0

    const-wide/16 v2, 0x0

    invoke-static {v1, v2, v3}, Lru/stalker/anomaly/GameDownload;->totalLength(Ljava/net/HttpURLConnection;J)J

    move-result-wide v2
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 1204
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    return-wide v2

    .line 1202
    :cond_0
    :try_start_1
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->getContentLengthLong()J

    move-result-wide v2
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 1204
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    return-wide v2

    .line 1200
    :cond_1
    :try_start_2
    new-instance v2, Lru/stalker/anomaly/GameDownload$Fatal;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " \u043d\u0435\u0442 \u0430\u0440\u0445\u0438\u0432\u0430 (\u043f\u0440\u0438\u0448\u043b\u0430 \u0432\u0435\u0431-\u0441\u0442\u0440\u0430\u043d\u0438\u0446\u0430)."

    invoke-virtual {v3, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v2, p1}, Lru/stalker/anomaly/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    move-exception p1

    .line 1204
    invoke-virtual {v1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 1205
    throw p1
.end method

.method private resolve(Ljava/util/List;)Lru/stalker/anomaly/GameDownload$Item;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lru/stalker/anomaly/GameDownload$Item;",
            ">;)",
            "Lru/stalker/anomaly/GameDownload$Item;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 201
    iget-object v0, p0, Lru/stalker/anomaly/GameDownload;->link:Ljava/lang/String;

    invoke-static {v0}, Landroid/net/Uri;->parse(Ljava/lang/String;)Landroid/net/Uri;

    move-result-object v0

    .line 202
    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v1

    const-string v2, ""

    if-nez v1, :cond_0

    move-object v1, v2

    goto :goto_0

    :cond_0
    invoke-virtual {v0}, Landroid/net/Uri;->getScheme()Ljava/lang/String;

    move-result-object v1

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v1, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 203
    :goto_0
    invoke-virtual {v0}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_1

    goto :goto_1

    :cond_1
    invoke-virtual {v0}, Landroid/net/Uri;->getHost()Ljava/lang/String;

    move-result-object v2

    sget-object v3, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v2, v3}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v2

    .line 204
    :goto_1
    const-string v3, "https"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    if-nez v3, :cond_3

    const-string v3, "http"

    invoke-virtual {v1, v3}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    goto :goto_2

    :cond_2
    new-instance p1, Lru/stalker/anomaly/GameDownload$Fatal;

    const-string v0, "\u041d\u0443\u0436\u043d\u0430 \u0441\u0441\u044b\u043b\u043a\u0430, \u043a\u043e\u0442\u043e\u0440\u0430\u044f \u043d\u0430\u0447\u0438\u043d\u0430\u0435\u0442\u0441\u044f \u0441 https://"

    invoke-direct {p1, v0}, Lru/stalker/anomaly/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw p1

    .line 205
    :cond_3
    :goto_2
    const-string v1, "disk.yandex."

    invoke-virtual {v2, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v1

    if-nez v1, :cond_7

    const-string v1, "yadi.sk"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-nez v1, :cond_7

    const-string v1, ".yadi.sk"

    invoke-virtual {v2, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_4

    goto :goto_4

    .line 206
    :cond_4
    const-string v1, "drive.google.com"

    invoke-virtual {v2, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_6

    const-string v1, "docs.google.com"

    invoke-virtual {v2, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-nez v1, :cond_6

    const-string v1, "drive.usercontent.google.com"

    invoke-virtual {v2, v1}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_5

    goto :goto_3

    .line 208
    :cond_5
    invoke-direct {p0, v0, p1}, Lru/stalker/anomaly/GameDownload;->resolveDirect(Landroid/net/Uri;Ljava/util/List;)Lru/stalker/anomaly/GameDownload$Item;

    move-result-object p1

    return-object p1

    .line 207
    :cond_6
    :goto_3
    invoke-direct {p0, v0}, Lru/stalker/anomaly/GameDownload;->resolveGoogle(Landroid/net/Uri;)Lru/stalker/anomaly/GameDownload$Item;

    move-result-object p1

    return-object p1

    .line 205
    :cond_7
    :goto_4
    invoke-direct {p0, p1}, Lru/stalker/anomaly/GameDownload;->resolveYandex(Ljava/util/List;)Lru/stalker/anomaly/GameDownload$Item;

    move-result-object p1

    return-object p1
.end method

.method private resolveDirect(Landroid/net/Uri;Ljava/util/List;)Lru/stalker/anomaly/GameDownload$Item;
    .locals 20
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Landroid/net/Uri;",
            "Ljava/util/List<",
            "Lru/stalker/anomaly/GameDownload$Item;",
            ">;)",
            "Lru/stalker/anomaly/GameDownload$Item;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v2, p2

    .line 293
    invoke-virtual/range {p1 .. p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    const-string v3, ""

    if-nez v0, :cond_0

    move-object v4, v3

    goto :goto_0

    :cond_0
    invoke-virtual/range {p1 .. p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0

    move-object v4, v0

    .line 294
    :goto_0
    new-instance v5, Lru/stalker/anomaly/GameDownload$Item;

    const/4 v6, 0x0

    invoke-direct {v5, v6}, Lru/stalker/anomaly/GameDownload$Item;-><init>(Lru/stalker/anomaly/GameDownload-IA;)V

    .line 295
    const-string v0, "game.zip"

    iput-object v0, v5, Lru/stalker/anomaly/GameDownload$Item;->name:Ljava/lang/String;

    .line 296
    iget-object v0, v1, Lru/stalker/anomaly/GameDownload;->link:Ljava/lang/String;

    iput-object v0, v5, Lru/stalker/anomaly/GameDownload$Item;->url:Ljava/lang/String;

    .line 297
    const-string v7, ".7z"

    invoke-virtual {v4, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    const-string v8, "game.7z"

    if-eqz v0, :cond_1

    .line 298
    iput-object v8, v5, Lru/stalker/anomaly/GameDownload$Item;->name:Ljava/lang/String;

    return-object v5

    .line 301
    :cond_1
    const-string v9, ".zip"

    invoke-virtual {v4, v9}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto/16 :goto_11

    :cond_2
    const/4 v10, 0x6

    .line 303
    new-array v11, v10, [B

    .line 306
    :try_start_0
    iget-object v0, v1, Lru/stalker/anomaly/GameDownload;->link:Ljava/lang/String;

    const-string v13, "bytes=0-5"

    invoke-direct {v1, v0, v13}, Lru/stalker/anomaly/GameDownload;->open(Ljava/lang/String;Ljava/lang/String;)Ljava/net/HttpURLConnection;

    move-result-object v13

    .line 307
    const-string v0, "Content-Type"

    invoke-static {v13, v0}, Lru/stalker/anomaly/GameDownload;->header(Ljava/net/HttpURLConnection;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14
    :try_end_0
    .catch Lru/stalker/anomaly/GameDownload$Cancelled; {:try_start_0 .. :try_end_0} :catch_9
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_8

    .line 308
    :try_start_1
    const-string v0, "Content-Disposition"

    invoke-static {v13, v0}, Lru/stalker/anomaly/GameDownload;->header(Ljava/net/HttpURLConnection;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    sget-object v15, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v15}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v15
    :try_end_1
    .catch Lru/stalker/anomaly/GameDownload$Cancelled; {:try_start_1 .. :try_end_1} :catch_9
    .catch Ljava/io/IOException; {:try_start_1 .. :try_end_1} :catch_7

    .line 309
    :try_start_2
    invoke-virtual {v13}, Ljava/net/HttpURLConnection;->getURL()Ljava/net/URL;

    move-result-object v0
    :try_end_2
    .catch Lru/stalker/anomaly/GameDownload$Cancelled; {:try_start_2 .. :try_end_2} :catch_9
    .catch Ljava/io/IOException; {:try_start_2 .. :try_end_2} :catch_6

    if-eqz v0, :cond_4

    :try_start_3
    invoke-virtual {v13}, Ljava/net/HttpURLConnection;->getURL()Ljava/net/URL;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/URL;->getPath()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_3

    goto :goto_1

    :cond_3
    invoke-virtual {v13}, Ljava/net/HttpURLConnection;->getURL()Ljava/net/URL;

    move-result-object v0

    invoke-virtual {v0}, Ljava/net/URL;->getPath()Ljava/lang/String;

    move-result-object v0

    sget-object v6, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v0, v6}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v0
    :try_end_3
    .catch Lru/stalker/anomaly/GameDownload$Cancelled; {:try_start_3 .. :try_end_3} :catch_9
    .catch Ljava/io/IOException; {:try_start_3 .. :try_end_3} :catch_0

    move-object v6, v0

    goto :goto_2

    :catch_0
    move-object v6, v3

    const/4 v12, 0x0

    const/16 v16, 0x0

    goto/16 :goto_8

    :cond_4
    :goto_1
    move-object v6, v3

    .line 313
    :goto_2
    :try_start_4
    invoke-virtual {v13}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v0
    :try_end_4
    .catch Lru/stalker/anomaly/GameDownload$Cancelled; {:try_start_4 .. :try_end_4} :catch_9
    .catch Ljava/io/IOException; {:try_start_4 .. :try_end_4} :catch_5

    const/16 v16, 0x0

    const/16 v12, 0xc8

    if-eq v0, v12, :cond_5

    const/16 v12, 0xce

    if-ne v0, v12, :cond_9

    .line 314
    :cond_5
    :try_start_5
    const-string v0, "text/html"

    invoke-virtual {v14, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0
    :try_end_5
    .catch Lru/stalker/anomaly/GameDownload$Cancelled; {:try_start_5 .. :try_end_5} :catch_9
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_4

    if-nez v0, :cond_9

    .line 315
    :try_start_6
    invoke-virtual {v13}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v12
    :try_end_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_1
    .catch Lru/stalker/anomaly/GameDownload$Cancelled; {:try_start_6 .. :try_end_6} :catch_9

    move-object/from16 v17, v6

    move/from16 v6, v16

    :goto_3
    if-ge v6, v10, :cond_8

    rsub-int/lit8 v0, v6, 0x6

    .line 317
    :try_start_7
    invoke-virtual {v12, v11, v6, v0}, Ljava/io/InputStream;->read([BII)I

    move-result v0
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_0

    if-gtz v0, :cond_6

    goto :goto_5

    :cond_6
    add-int/2addr v6, v0

    goto :goto_3

    :catchall_0
    move-exception v0

    move-object v10, v0

    if-eqz v12, :cond_7

    .line 315
    :try_start_8
    invoke-virtual {v12}, Ljava/io/InputStream;->close()V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_1

    goto :goto_4

    :catchall_1
    move-exception v0

    :try_start_9
    invoke-virtual {v10, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_7
    :goto_4
    throw v10

    :cond_8
    :goto_5
    if-eqz v12, :cond_a

    .line 321
    invoke-virtual {v12}, Ljava/io/InputStream;->close()V
    :try_end_9
    .catch Ljava/io/IOException; {:try_start_9 .. :try_end_9} :catch_2
    .catch Lru/stalker/anomaly/GameDownload$Cancelled; {:try_start_9 .. :try_end_9} :catch_9

    goto :goto_6

    :catch_1
    :cond_9
    move-object/from16 v17, v6

    move/from16 v6, v16

    .line 323
    :catch_2
    :cond_a
    :goto_6
    :try_start_a
    invoke-virtual {v13}, Ljava/net/HttpURLConnection;->disconnect()V
    :try_end_a
    .catch Lru/stalker/anomaly/GameDownload$Cancelled; {:try_start_a .. :try_end_a} :catch_9
    .catch Ljava/io/IOException; {:try_start_a .. :try_end_a} :catch_3

    move-object/from16 v0, v17

    goto :goto_9

    :catch_3
    move v12, v6

    move-object/from16 v6, v17

    goto :goto_8

    :catch_4
    move-object/from16 v17, v6

    goto :goto_7

    :catch_5
    move-object/from16 v17, v6

    const/16 v16, 0x0

    goto :goto_7

    :catch_6
    const/16 v16, 0x0

    move-object v6, v3

    goto :goto_7

    :catch_7
    const/16 v16, 0x0

    move-object v6, v3

    move-object v15, v6

    goto :goto_7

    :catch_8
    const/16 v16, 0x0

    move-object v6, v3

    move-object v14, v6

    move-object v15, v14

    :goto_7
    move/from16 v12, v16

    :goto_8
    move-object v0, v6

    move v6, v12

    :goto_9
    const/4 v13, 0x4

    const/16 v17, 0x1

    const/4 v10, 0x6

    const/16 v19, 0x2

    if-lt v6, v10, :cond_b

    .line 329
    aget-byte v10, v11, v16

    const/16 v18, 0x3

    const/16 v12, 0x37

    if-ne v10, v12, :cond_c

    aget-byte v10, v11, v17

    const/16 v12, 0x7a

    if-ne v10, v12, :cond_c

    aget-byte v10, v11, v19

    and-int/lit16 v10, v10, 0xff

    const/16 v12, 0xbc

    if-ne v10, v12, :cond_c

    aget-byte v10, v11, v18

    and-int/lit16 v10, v10, 0xff

    const/16 v12, 0xaf

    if-ne v10, v12, :cond_c

    aget-byte v10, v11, v13

    const/16 v12, 0x27

    if-ne v10, v12, :cond_c

    const/4 v10, 0x5

    aget-byte v10, v11, v10

    const/16 v12, 0x1c

    if-ne v10, v12, :cond_c

    move/from16 v10, v17

    goto :goto_a

    :cond_b
    const/16 v18, 0x3

    :cond_c
    move/from16 v10, v16

    :goto_a
    if-lt v6, v13, :cond_d

    .line 331
    aget-byte v12, v11, v16

    const/16 v13, 0x50

    if-ne v12, v13, :cond_d

    aget-byte v12, v11, v17

    const/16 v13, 0x4b

    if-ne v12, v13, :cond_d

    aget-byte v12, v11, v19

    move/from16 v13, v18

    if-ne v12, v13, :cond_d

    aget-byte v12, v11, v13

    const/4 v13, 0x4

    if-ne v12, v13, :cond_d

    move/from16 v12, v17

    goto :goto_b

    :cond_d
    move/from16 v12, v16

    :goto_b
    if-nez v10, :cond_19

    .line 332
    const-string v10, "7z"

    invoke-virtual {v14, v10}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_19

    invoke-virtual {v15, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v10

    if-nez v10, :cond_19

    invoke-virtual {v0, v7}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_e

    goto/16 :goto_12

    :cond_e
    if-nez v12, :cond_18

    .line 336
    const-string v7, "zip"

    invoke-virtual {v14, v7}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_18

    invoke-virtual {v15, v9}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_18

    invoke-virtual {v0, v9}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v7

    if-eqz v7, :cond_f

    goto/16 :goto_11

    .line 337
    :cond_f
    const-string v5, ".rar"

    invoke-virtual {v15, v5}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v7

    if-nez v7, :cond_17

    invoke-virtual {v0, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_17

    const/4 v13, 0x4

    if-lt v6, v13, :cond_10

    aget-byte v0, v11, v16

    const/16 v5, 0x52

    if-ne v0, v5, :cond_10

    aget-byte v0, v11, v17

    const/16 v5, 0x61

    if-ne v0, v5, :cond_10

    aget-byte v0, v11, v19

    const/16 v5, 0x72

    if-ne v0, v5, :cond_10

    const/16 v18, 0x3

    aget-byte v0, v11, v18

    const/16 v5, 0x21

    if-eq v0, v5, :cond_17

    .line 339
    :cond_10
    invoke-static {v4}, Lru/stalker/anomaly/GameDownload;->targetOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_16

    .line 342
    iget-object v0, v1, Lru/stalker/anomaly/GameDownload;->link:Ljava/lang/String;

    const-string v5, "/"

    invoke-virtual {v0, v5}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_11

    iget-object v0, v1, Lru/stalker/anomaly/GameDownload;->link:Ljava/lang/String;

    goto :goto_c

    :cond_11
    iget-object v0, v1, Lru/stalker/anomaly/GameDownload;->link:Ljava/lang/String;

    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 343
    :goto_c
    const-string v5, ".*/db/?"

    invoke-virtual {v4, v5}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v4

    if-eqz v4, :cond_12

    invoke-virtual {v0}, Ljava/lang/String;->length()I

    move-result v4

    add-int/lit8 v4, v4, -0x1

    move/from16 v5, v16

    invoke-virtual {v0, v5, v4}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object v0

    const-string v4, "[^/]*$"

    invoke-virtual {v0, v4, v3}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    goto :goto_d

    :cond_12
    move/from16 v5, v16

    .line 344
    :goto_d
    sget-object v3, Lru/stalker/anomaly/GameDownload;->DIRECT_FILES:[Ljava/lang/String;

    array-length v4, v3

    move v6, v5

    :goto_e
    if-ge v6, v4, :cond_13

    aget-object v7, v3, v6

    .line 345
    invoke-direct {v1}, Lru/stalker/anomaly/GameDownload;->check()V

    .line 346
    iget-object v8, v1, Lru/stalker/anomaly/GameDownload;->ui:Lru/stalker/anomaly/GameDownload$Listener;

    new-instance v9, Ljava/lang/StringBuilder;

    const-string v10, "\u041f\u0440\u043e\u0432\u0435\u0440\u044f\u044e "

    invoke-direct {v9, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v10, "\u2026"

    invoke-virtual {v9, v10}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    invoke-interface {v8, v9}, Lru/stalker/anomaly/GameDownload$Listener;->onStatus(Ljava/lang/String;)V

    .line 347
    new-instance v8, Lru/stalker/anomaly/GameDownload$Item;

    const/4 v9, 0x0

    invoke-direct {v8, v9}, Lru/stalker/anomaly/GameDownload$Item;-><init>(Lru/stalker/anomaly/GameDownload-IA;)V

    .line 348
    iput-object v7, v8, Lru/stalker/anomaly/GameDownload$Item;->name:Ljava/lang/String;

    .line 349
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    iput-object v7, v8, Lru/stalker/anomaly/GameDownload$Item;->url:Ljava/lang/String;

    .line 350
    iget-object v7, v8, Lru/stalker/anomaly/GameDownload$Item;->url:Ljava/lang/String;

    invoke-direct {v1, v7}, Lru/stalker/anomaly/GameDownload;->remoteSize(Ljava/lang/String;)J

    move-result-wide v9

    iput-wide v9, v8, Lru/stalker/anomaly/GameDownload$Item;->size:J

    .line 351
    invoke-interface {v2, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    add-int/lit8 v6, v6, 0x1

    goto :goto_e

    .line 353
    :cond_13
    sget-object v3, Lru/stalker/anomaly/GameDownload;->DIRECT_OPTIONAL:[Ljava/lang/String;

    array-length v4, v3

    move v12, v5

    :goto_f
    if-ge v12, v4, :cond_15

    aget-object v5, v3, v12

    .line 354
    invoke-direct {v1}, Lru/stalker/anomaly/GameDownload;->check()V

    .line 355
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v6, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    invoke-direct {v1, v6}, Lru/stalker/anomaly/GameDownload;->optionalSize(Ljava/lang/String;)J

    move-result-wide v6

    const-wide/16 v8, 0x0

    cmp-long v8, v6, v8

    if-gtz v8, :cond_14

    goto :goto_10

    .line 357
    :cond_14
    new-instance v8, Lru/stalker/anomaly/GameDownload$Item;

    const/4 v9, 0x0

    invoke-direct {v8, v9}, Lru/stalker/anomaly/GameDownload$Item;-><init>(Lru/stalker/anomaly/GameDownload-IA;)V

    .line 358
    iput-object v5, v8, Lru/stalker/anomaly/GameDownload$Item;->name:Ljava/lang/String;

    .line 359
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    iput-object v5, v8, Lru/stalker/anomaly/GameDownload$Item;->url:Ljava/lang/String;

    .line 360
    iput-wide v6, v8, Lru/stalker/anomaly/GameDownload$Item;->size:J

    .line 361
    invoke-interface {v2, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_10
    add-int/lit8 v12, v12, 0x1

    goto :goto_f

    :cond_15
    const/4 v9, 0x0

    return-object v9

    .line 340
    :cond_16
    new-instance v0, Lru/stalker/anomaly/GameDownload$Fatal;

    const-string v2, "\u042d\u0442\u043e \u0441\u0441\u044b\u043b\u043a\u0430 \u043d\u0430 \u043e\u0434\u0438\u043d \u0430\u0440\u0445\u0438\u0432. \u0412\u0441\u0442\u0430\u0432\u044c\u0442\u0435 \u0441\u0441\u044b\u043b\u043a\u0443 \u043d\u0430 \u043f\u0430\u043f\u043a\u0443 \u0438\u0433\u0440\u044b (\u0433\u0434\u0435 \u043b\u0435\u0436\u0438\u0442 \u043f\u0430\u043f\u043a\u0430 db) \u0438\u043b\u0438 \u043d\u0430 zip \u0441 \u043d\u0435\u0439."

    invoke-direct {v0, v2}, Lru/stalker/anomaly/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v0

    .line 338
    :cond_17
    new-instance v0, Lru/stalker/anomaly/GameDownload$Fatal;

    const-string v2, "\u041f\u043e \u0441\u0441\u044b\u043b\u043a\u0435 \u0430\u0440\u0445\u0438\u0432 RAR \u2014 \u043b\u0430\u0443\u043d\u0447\u0435\u0440 \u0440\u0430\u0441\u043f\u0430\u043a\u043e\u0432\u044b\u0432\u0430\u0435\u0442 \u0442\u043e\u043b\u044c\u043a\u043e 7z \u0438 zip. \u041d\u0443\u0436\u043d\u0430 \u0441\u0441\u044b\u043b\u043a\u0430 \u043d\u0430 \u0430\u0440\u0445\u0438\u0432 .7z (\u043a\u0430\u043a \u043d\u0430 ModDB) \u0438\u043b\u0438 \u043d\u0430 zip."

    invoke-direct {v0, v2}, Lru/stalker/anomaly/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_18
    :goto_11
    return-object v5

    .line 333
    :cond_19
    :goto_12
    iput-object v8, v5, Lru/stalker/anomaly/GameDownload$Item;->name:Ljava/lang/String;

    return-object v5

    :catch_9
    move-exception v0

    .line 325
    throw v0
.end method

.method private resolveGoogle(Landroid/net/Uri;)Lru/stalker/anomaly/GameDownload$Item;
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 274
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_0

    const-string v0, ""

    goto :goto_0

    :cond_0
    invoke-virtual {p1}, Landroid/net/Uri;->getPath()Ljava/lang/String;

    move-result-object v0

    .line 275
    :goto_0
    const-string v1, "/folders/"

    invoke-virtual {v0, v1}, Ljava/lang/String;->contains(Ljava/lang/CharSequence;)Z

    move-result v0

    if-nez v0, :cond_4

    .line 279
    const-string v0, "id"

    invoke-virtual {p1, v0}, Landroid/net/Uri;->getQueryParameter(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 280
    invoke-virtual {p1}, Landroid/net/Uri;->getPathSegments()Ljava/util/List;

    move-result-object p1

    const/4 v1, 0x0

    :goto_1
    if-nez v0, :cond_2

    add-int/lit8 v2, v1, 0x1

    .line 281
    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result v3

    if-ge v2, v3, :cond_2

    .line 282
    const-string v3, "d"

    invoke-interface {p1, v1}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v1

    invoke-virtual {v3, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {p1, v2}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    :cond_1
    move v1, v2

    goto :goto_1

    :cond_2
    if-eqz v0, :cond_3

    .line 284
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result p1

    if-nez p1, :cond_3

    .line 285
    new-instance p1, Lru/stalker/anomaly/GameDownload$Item;

    const/4 v1, 0x0

    invoke-direct {p1, v1}, Lru/stalker/anomaly/GameDownload$Item;-><init>(Lru/stalker/anomaly/GameDownload-IA;)V

    .line 286
    const-string v1, "google-drive.zip"

    iput-object v1, p1, Lru/stalker/anomaly/GameDownload$Item;->name:Ljava/lang/String;

    .line 288
    invoke-static {v0}, Lru/stalker/anomaly/GameDownload;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "https://drive.usercontent.google.com/download?id="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "&export=download&confirm=t"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lru/stalker/anomaly/GameDownload$Item;->url:Ljava/lang/String;

    return-object p1

    .line 284
    :cond_3
    new-instance p1, Lru/stalker/anomaly/GameDownload$Fatal;

    const-string v0, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u043f\u043e\u043d\u044f\u0442\u044c \u0441\u0441\u044b\u043b\u043a\u0443 \u0413\u0443\u0433\u043b \u0414\u0438\u0441\u043a\u0430: \u043d\u0443\u0436\u043d\u0430 \u0441\u0441\u044b\u043b\u043a\u0430 \u043d\u0430 \u0444\u0430\u0439\u043b."

    invoke-direct {p1, v0}, Lru/stalker/anomaly/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw p1

    .line 276
    :cond_4
    new-instance p1, Lru/stalker/anomaly/GameDownload$Fatal;

    const-string v0, "\u041f\u0430\u043f\u043a\u0443 \u0413\u0443\u0433\u043b \u0414\u0438\u0441\u043a\u0430 \u0442\u0430\u043a \u043d\u0435 \u0441\u043a\u0430\u0447\u0430\u0442\u044c. \u0423\u043f\u0430\u043a\u0443\u0439\u0442\u0435 \u043f\u0430\u043f\u043a\u0443 db \u00ab\u0410\u043d\u043e\u043c\u0430\u043b\u0438\u0438\u00bb \u0432 \u043e\u0434\u0438\u043d zip, \u043e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u043a \u043d\u0435\u043c\u0443 \u0434\u043e\u0441\u0442\u0443\u043f \u043f\u043e \u0441\u0441\u044b\u043b\u043a\u0435 \u0438 \u0432\u0441\u0442\u0430\u0432\u044c\u0442\u0435 \u0441\u0441\u044b\u043b\u043a\u0443 \u043d\u0430 \u044d\u0442\u043e\u0442 zip."

    invoke-direct {p1, v0}, Lru/stalker/anomaly/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private resolveYandex(Ljava/util/List;)Lru/stalker/anomaly/GameDownload$Item;
    .locals 4
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Ljava/util/List<",
            "Lru/stalker/anomaly/GameDownload$Item;",
            ">;)",
            "Lru/stalker/anomaly/GameDownload$Item;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 212
    iget-object v0, p0, Lru/stalker/anomaly/GameDownload;->link:Ljava/lang/String;

    iput-object v0, p0, Lru/stalker/anomaly/GameDownload;->yandexKey:Ljava/lang/String;

    .line 213
    invoke-static {v0}, Lru/stalker/anomaly/GameDownload;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "https://cloud-api.yandex.net/v1/disk/public/resources?limit=1000&public_key="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lru/stalker/anomaly/GameDownload;->yandexJson(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    .line 214
    const-string v1, "type"

    invoke-virtual {v0, v1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    const-string v2, "file"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_2

    .line 215
    const-string p1, "name"

    invoke-virtual {v0, p1}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 216
    sget-object v1, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p1, v1}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v1

    .line 217
    const-string v3, ".zip"

    invoke-virtual {v1, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-nez v3, :cond_1

    const-string v3, ".7z"

    invoke-virtual {v1, v3}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_0

    goto :goto_0

    .line 218
    :cond_0
    new-instance v0, Lru/stalker/anomaly/GameDownload$Fatal;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u041f\u043e \u0441\u0441\u044b\u043b\u043a\u0435 \u043e\u0434\u0438\u043d \u0444\u0430\u0439\u043b ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, "). \u041d\u0443\u0436\u043d\u0430 \u0441\u0441\u044b\u043b\u043a\u0430 \u043d\u0430 \u043f\u0430\u043f\u043a\u0443 \u0441 \u00ab\u0410\u043d\u043e\u043c\u0430\u043b\u0438\u0435\u0439\u00bb, \u043d\u0430 zip-\u0430\u0440\u0445\u0438\u0432 \u0438\u043b\u0438 \u043d\u0430 \u0430\u0440\u0445\u0438\u0432 7z \u0441 ModDB."

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lru/stalker/anomaly/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v0

    .line 221
    :cond_1
    :goto_0
    new-instance v1, Lru/stalker/anomaly/GameDownload$Item;

    invoke-direct {v1, v2}, Lru/stalker/anomaly/GameDownload$Item;-><init>(Lru/stalker/anomaly/GameDownload-IA;)V

    .line 222
    iput-object p1, v1, Lru/stalker/anomaly/GameDownload$Item;->name:Ljava/lang/String;

    .line 223
    const-string p1, "size"

    const-wide/16 v2, -0x1

    invoke-virtual {v0, p1, v2, v3}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v2

    iput-wide v2, v1, Lru/stalker/anomaly/GameDownload$Item;->size:J

    .line 224
    const-string p1, ""

    iput-object p1, v1, Lru/stalker/anomaly/GameDownload$Item;->path:Ljava/lang/String;

    return-object v1

    :cond_2
    const/4 v1, 0x0

    .line 227
    invoke-direct {p0, v0, p1, v1}, Lru/stalker/anomaly/GameDownload;->yandexDir(Lorg/json/JSONObject;Ljava/util/List;I)Lru/stalker/anomaly/GameDownload$Item;

    move-result-object v0

    .line 228
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_4

    if-eqz v0, :cond_3

    goto :goto_1

    .line 229
    :cond_3
    new-instance p1, Lru/stalker/anomaly/GameDownload$Fatal;

    const-string v0, "\u0412 \u043f\u0430\u043f\u043a\u0435 \u043d\u0430 \u042f\u043d\u0434\u0435\u043a\u0441 \u0414\u0438\u0441\u043a\u0435 \u043d\u0435 \u043d\u0430\u0448\u043b\u043e\u0441\u044c \u0444\u0430\u0439\u043b\u043e\u0432 \u00ab\u0410\u043d\u043e\u043c\u0430\u043b\u0438\u0438\u00bb (\u043f\u0430\u043f\u043a\u0430 db) \u0438 zip-\u0430\u0440\u0445\u0438\u0432\u0430 \u0441 \u043d\u0438\u043c\u0438."

    invoke-direct {p1, v0}, Lru/stalker/anomaly/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw p1

    .line 230
    :cond_4
    :goto_1
    invoke-interface {p1}, Ljava/util/List;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_5

    return-object v0

    :cond_5
    return-object v2
.end method

.method private retryPause(ILjava/io/IOException;)V
    .locals 4
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const/16 v0, 0x28

    if-ge p1, v0, :cond_1

    mul-int/lit8 p1, p1, 0x2

    add-int/lit8 p1, p1, 0x2

    const/16 v0, 0x1e

    .line 1228
    invoke-static {v0, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    :goto_0
    if-lez p1, :cond_0

    .line 1230
    invoke-direct {p0}, Lru/stalker/anomaly/GameDownload;->check()V

    .line 1231
    iget-object v0, p0, Lru/stalker/anomaly/GameDownload;->ui:Lru/stalker/anomaly/GameDownload$Listener;

    invoke-virtual {p2}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u0421\u0432\u044f\u0437\u044c \u043f\u0440\u0435\u0440\u0432\u0430\u043b\u0430\u0441\u044c ("

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "), \u043f\u043e\u0432\u0442\u043e\u0440 \u0447\u0435\u0440\u0435\u0437 "

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v1, " \u0441\u2026"

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-interface {v0, v1}, Lru/stalker/anomaly/GameDownload$Listener;->onStatus(Ljava/lang/String;)V

    const-wide/16 v0, 0x3e8

    .line 1232
    :try_start_0
    invoke-static {v0, v1}, Ljava/lang/Thread;->sleep(J)V
    :try_end_0
    .catch Ljava/lang/InterruptedException; {:try_start_0 .. :try_end_0} :catch_0

    add-int/lit8 p1, p1, -0x1

    goto :goto_0

    :catch_0
    new-instance p1, Lru/stalker/anomaly/GameDownload$Cancelled;

    invoke-direct {p1}, Lru/stalker/anomaly/GameDownload$Cancelled;-><init>()V

    throw p1

    :cond_0
    return-void

    .line 1227
    :cond_1
    new-instance p1, Lru/stalker/anomaly/GameDownload$Fatal;

    invoke-virtual {p2}, Ljava/io/IOException;->getMessage()Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u041d\u0435 \u043f\u043e\u043b\u0443\u0447\u0430\u0435\u0442\u0441\u044f \u0441\u043a\u0430\u0447\u0430\u0442\u044c: "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    invoke-direct {p1, p2}, Lru/stalker/anomaly/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private snapshotFile(Ljava/lang/String;I)Ljava/io/File;
    .locals 4

    .line 598
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lru/stalker/anomaly/GameDownload;->dir:Ljava/io/File;

    invoke-virtual {p1}, Ljava/lang/String;->hashCode()I

    move-result p1

    invoke-static {p1}, Ljava/lang/Integer;->toHexString(I)Ljava/lang/String;

    move-result-object p1

    if-gez p2, :cond_0

    const-string p2, ""

    goto :goto_0

    :cond_0
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "_"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :goto_0
    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, ".download_7z_state_"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    return-object v0
.end method

.method private storedUntilDescriptor(Lru/stalker/anomaly/GameDownload$Entry;Lru/stalker/anomaly/GameDownload$ZipStream;Ljava/io/OutputStream;Ljava/util/zip/CRC32;Ljava/lang/String;J)J
    .locals 22
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v0, p1

    move-object/from16 v1, p2

    move-object/from16 v2, p3

    move-object/from16 v3, p4

    .line 1050
    iget-boolean v4, v0, Lru/stalker/anomaly/GameDownload$Entry;->zip64:Z

    if-eqz v4, :cond_0

    const/16 v4, 0x18

    goto :goto_0

    :cond_0
    const/16 v4, 0x10

    :goto_0
    const/high16 v5, 0x20000

    add-int/2addr v5, v4

    .line 1051
    new-array v6, v5, [B

    const-wide/16 v7, 0x0

    move-wide v11, v7

    const/4 v10, 0x0

    :goto_1
    sub-int v13, v5, v10

    .line 1055
    invoke-virtual {v1, v6, v10, v13}, Lru/stalker/anomaly/GameDownload$ZipStream;->read([BII)I

    move-result v13

    if-gtz v13, :cond_2

    cmp-long v0, p6, v7

    if-lez v0, :cond_1

    .line 1057
    iget-wide v0, v1, Lru/stalker/anomaly/GameDownload$ZipStream;->pos:J

    cmp-long v0, v0, p6

    if-ltz v0, :cond_1

    .line 1058
    new-instance v0, Lru/stalker/anomaly/GameDownload$Fatal;

    const-string v1, "\u0412 zip \u043d\u0435 \u043d\u0430\u0448\u043b\u043e\u0441\u044c \u043a\u043e\u043d\u0446\u0430 \u043d\u0435\u0441\u0436\u0430\u0442\u043e\u0433\u043e \u0444\u0430\u0439\u043b\u0430 (\u0430\u0440\u0445\u0438\u0432 \u0437\u0430\u043f\u0438\u0441\u0430\u043d \u0431\u0435\u0437 \u043f\u043e\u0434\u043f\u0438\u0441\u0435\u0439). \u041f\u0435\u0440\u0435\u0441\u043e\u0431\u0435\u0440\u0438\u0442\u0435 \u0435\u0433\u043e \u0432 7-Zip \u0438\u043b\u0438 \u0432\u044b\u043b\u043e\u0436\u0438\u0442\u0435 \u043f\u0430\u043f\u043a\u0443 \u0441 \u0430\u0440\u0445\u0438\u0432\u0430\u043c\u0438."

    invoke-direct {v0, v1}, Lru/stalker/anomaly/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1061
    :cond_1
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u0430\u0440\u0445\u0438\u0432 \u043e\u0431\u043e\u0440\u0432\u0430\u043b\u0441\u044f"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    :cond_2
    add-int/2addr v10, v13

    const/4 v13, 0x0

    :goto_2
    add-int v14, v13, v4

    if-gt v14, v10, :cond_8

    .line 1065
    aget-byte v15, v6, v13

    const/16 v7, 0x50

    if-ne v15, v7, :cond_7

    add-int/lit8 v7, v13, 0x1

    aget-byte v7, v6, v7

    const/16 v8, 0x4b

    if-ne v7, v8, :cond_7

    add-int/lit8 v7, v13, 0x2

    aget-byte v7, v6, v7

    const/4 v8, 0x7

    if-ne v7, v8, :cond_7

    add-int/lit8 v7, v13, 0x3

    aget-byte v7, v6, v7

    const/16 v8, 0x8

    if-eq v7, v8, :cond_3

    goto :goto_4

    .line 1066
    :cond_3
    iget-boolean v7, v0, Lru/stalker/anomaly/GameDownload$Entry;->zip64:Z

    if-eqz v7, :cond_4

    add-int/lit8 v7, v13, 0x8

    invoke-static {v6, v7}, Lru/stalker/anomaly/GameDownload;->le64([BI)J

    move-result-wide v7

    goto :goto_3

    :cond_4
    add-int/lit8 v7, v13, 0x8

    invoke-static {v6, v7}, Lru/stalker/anomaly/GameDownload;->le32([BI)J

    move-result-wide v7

    :goto_3
    move/from16 v16, v10

    int-to-long v9, v13

    add-long/2addr v9, v11

    cmp-long v7, v7, v9

    if-eqz v7, :cond_5

    goto :goto_5

    :cond_5
    if-eqz v2, :cond_6

    const/4 v15, 0x0

    .line 1068
    invoke-virtual {v2, v6, v15, v13}, Ljava/io/OutputStream;->write([BII)V

    invoke-virtual {v3, v6, v15, v13}, Ljava/util/zip/CRC32;->update([BII)V

    :cond_6
    add-int/lit8 v2, v13, 0x4

    .line 1070
    invoke-static {v6, v2}, Lru/stalker/anomaly/GameDownload;->le32([BI)J

    move-result-wide v2

    iput-wide v2, v0, Lru/stalker/anomaly/GameDownload$Entry;->crc:J

    .line 1071
    iput-wide v9, v0, Lru/stalker/anomaly/GameDownload$Entry;->usize:J

    sub-int v0, v16, v13

    sub-int/2addr v0, v4

    .line 1072
    invoke-virtual {v1, v6, v14, v0}, Lru/stalker/anomaly/GameDownload$ZipStream;->unread([BII)V

    return-wide v9

    :cond_7
    :goto_4
    move/from16 v16, v10

    :goto_5
    add-int/lit8 v13, v13, 0x1

    move/from16 v10, v16

    const-wide/16 v7, 0x0

    goto :goto_2

    :cond_8
    move/from16 v16, v10

    add-int/lit8 v7, v4, -0x1

    .line 1075
    invoke-static {v10, v7}, Ljava/lang/Math;->min(II)I

    move-result v7

    sub-int/2addr v10, v7

    const/4 v15, 0x0

    if-eqz v2, :cond_9

    .line 1077
    invoke-virtual {v2, v6, v15, v10}, Ljava/io/OutputStream;->write([BII)V

    invoke-virtual {v3, v6, v15, v10}, Ljava/util/zip/CRC32;->update([BII)V

    :cond_9
    int-to-long v8, v10

    add-long/2addr v11, v8

    .line 1079
    invoke-static {v6, v10, v6, v15, v7}, Ljava/lang/System;->arraycopy(Ljava/lang/Object;ILjava/lang/Object;II)V

    .line 1081
    iget-wide v8, v1, Lru/stalker/anomaly/GameDownload$ZipStream;->pos:J

    move-object/from16 v16, p0

    move-object/from16 v17, p5

    move-wide/from16 v20, p6

    move-wide/from16 v18, v8

    invoke-direct/range {v16 .. v21}, Lru/stalker/anomaly/GameDownload;->progress(Ljava/lang/String;JJ)V

    .line 1082
    invoke-direct/range {p0 .. p0}, Lru/stalker/anomaly/GameDownload;->check()V

    move v10, v7

    const-wide/16 v7, 0x0

    goto/16 :goto_1
.end method

.method private streamZip(Lru/stalker/anomaly/GameDownload$Item;JLjava/lang/String;)V
    .locals 21
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-wide/from16 v2, p2

    move-object/from16 v9, p4

    .line 863
    invoke-direct/range {p0 .. p1}, Lru/stalker/anomaly/GameDownload;->urlFor(Lru/stalker/anomaly/GameDownload$Item;)Ljava/lang/String;

    move-result-object v4

    invoke-direct {v1, v4, v2, v3}, Lru/stalker/anomaly/GameDownload;->open(Ljava/lang/String;J)Ljava/net/HttpURLConnection;

    move-result-object v10

    const-wide/16 v11, 0x0

    cmp-long v4, v2, v11

    if-lez v4, :cond_0

    .line 864
    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->getResponseCode()I

    move-result v4

    const/16 v5, 0xce

    if-eq v4, v5, :cond_0

    move-wide v13, v11

    goto :goto_0

    :cond_0
    move-wide v13, v2

    .line 867
    :goto_0
    const-string v2, "Content-Type"

    invoke-static {v10, v2}, Lru/stalker/anomaly/GameDownload;->header(Ljava/net/HttpURLConnection;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    const-string v3, "text/html"

    invoke-virtual {v2, v3}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_1d

    .line 872
    invoke-static {v10, v13, v14}, Lru/stalker/anomaly/GameDownload;->totalLength(Ljava/net/HttpURLConnection;J)J

    move-result-wide v2

    cmp-long v4, v2, v11

    if-gtz v4, :cond_1

    .line 873
    iget-wide v4, v0, Lru/stalker/anomaly/GameDownload$Item;->size:J

    cmp-long v4, v4, v11

    if-lez v4, :cond_1

    iget-wide v2, v0, Lru/stalker/anomaly/GameDownload$Item;->size:J

    :cond_1
    move-wide v7, v2

    .line 874
    iget-wide v2, v0, Lru/stalker/anomaly/GameDownload$Item;->size:J

    cmp-long v0, v2, v11

    const-string v15, "\u0430\u0440\u0445\u0438\u0432 \u043f\u043e \u0441\u0441\u044b\u043b\u043a\u0435 \u0438\u0437\u043c\u0435\u043d\u0438\u043b\u0441\u044f \u2014 \u043d\u0430\u0447\u0438\u043d\u0430\u044e \u0441\u043d\u0430\u0447\u0430\u043b\u0430"

    if-gtz v0, :cond_4

    cmp-long v0, v7, v11

    if-lez v0, :cond_4

    .line 875
    iget-object v0, v1, Lru/stalker/anomaly/GameDownload;->prefs:Landroid/content/SharedPreferences;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v3, "_size"

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2, v7, v8}, Landroid/content/SharedPreferences;->getLong(Ljava/lang/String;J)J

    move-result-wide v4

    cmp-long v0, v4, v7

    if-eqz v0, :cond_3

    cmp-long v0, v13, v11

    if-gtz v0, :cond_2

    goto :goto_1

    .line 876
    :cond_2
    iget-object v0, v1, Lru/stalker/anomaly/GameDownload;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v9}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 877
    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 878
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v15}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 880
    :cond_3
    :goto_1
    iget-object v0, v1, Lru/stalker/anomaly/GameDownload;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v2, v7, v8}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    cmp-long v0, v13, v11

    if-nez v0, :cond_4

    const-wide v2, 0x401332c00L

    .line 881
    invoke-static {v7, v8, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v2

    invoke-direct {v1}, Lru/stalker/anomaly/GameDownload;->archiveBytes()J

    move-result-wide v4

    sub-long/2addr v2, v4

    invoke-direct {v1, v2, v3}, Lru/stalker/anomaly/GameDownload;->checkSpace(J)V

    .line 884
    :cond_4
    :try_start_0
    new-instance v3, Lru/stalker/anomaly/GameDownload$ZipStream;

    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0

    invoke-direct {v3, v0, v13, v14}, Lru/stalker/anomaly/GameDownload$ZipStream;-><init>(Ljava/io/InputStream;J)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_a

    .line 886
    :goto_2
    :try_start_1
    invoke-direct {v1}, Lru/stalker/anomaly/GameDownload;->check()V

    .line 887
    iget-wide v4, v3, Lru/stalker/anomaly/GameDownload$ZipStream;->pos:J

    .line 888
    iget-object v0, v1, Lru/stalker/anomaly/GameDownload;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v9, v4, v5}, Landroid/content/SharedPreferences$Editor;->putLong(Ljava/lang/String;J)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_7

    .line 891
    :try_start_2
    invoke-static {v3}, Lru/stalker/anomaly/GameDownload;->readLocalHeader(Lru/stalker/anomaly/GameDownload$ZipStream;)Lru/stalker/anomaly/GameDownload$Entry;

    move-result-object v2
    :try_end_2
    .catch Lru/stalker/anomaly/GameDownload$Fatal; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_7

    if-nez v2, :cond_5

    .line 930
    :try_start_3
    invoke-virtual {v3}, Lru/stalker/anomaly/GameDownload$ZipStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_a

    .line 931
    invoke-virtual {v10}, Ljava/net/HttpURLConnection;->disconnect()V

    return-void

    .line 899
    :cond_5
    :try_start_4
    iget-object v0, v2, Lru/stalker/anomaly/GameDownload$Entry;->name:Ljava/lang/String;

    invoke-static {v0}, Lru/stalker/anomaly/GameDownload;->lastSegment(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    .line 900
    iget-object v4, v2, Lru/stalker/anomaly/GameDownload$Entry;->name:Ljava/lang/String;

    invoke-static {v4}, Lru/stalker/anomaly/GameDownload;->targetOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_7

    if-eqz v4, :cond_6

    const/4 v6, 0x1

    goto :goto_3

    :cond_6
    const/4 v6, 0x0

    :goto_3
    const/16 v16, 0x0

    if-eqz v6, :cond_7

    .line 902
    :try_start_5
    invoke-direct {v1, v4}, Lru/stalker/anomaly/GameDownload;->target(Ljava/lang/String;)Ljava/io/File;

    move-result-object v4

    goto :goto_4

    :catchall_0
    move-exception v0

    move-object v2, v0

    move-object/from16 p1, v3

    move-object/from16 v19, v10

    goto/16 :goto_15

    :cond_7
    move-object/from16 v4, v16

    :goto_4
    if-eqz v6, :cond_8

    move/from16 p2, v6

    .line 903
    iget-wide v5, v2, Lru/stalker/anomaly/GameDownload$Entry;->usize:J

    cmp-long v5, v5, v11

    if-ltz v5, :cond_9

    invoke-virtual {v4}, Ljava/io/File;->length()J

    move-result-wide v5

    move-wide/from16 v17, v11

    iget-wide v11, v2, Lru/stalker/anomaly/GameDownload$Entry;->usize:J

    cmp-long v5, v5, v11

    if-nez v5, :cond_a

    const/4 v11, 0x0

    goto :goto_5

    :cond_8
    move/from16 p2, v6

    :cond_9
    move-wide/from16 v17, v11

    :cond_a
    move/from16 v11, p2

    :goto_5
    if-eqz v11, :cond_b

    .line 904
    iget-object v5, v1, Lru/stalker/anomaly/GameDownload;->ui:Lru/stalker/anomaly/GameDownload$Listener;

    invoke-virtual {v4}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6

    new-instance v12, Ljava/lang/StringBuilder;

    invoke-direct {v12}, Ljava/lang/StringBuilder;-><init>()V

    move-object/from16 p1, v0

    const-string v0, "\u0420\u0430\u0441\u043f\u0430\u043a\u043e\u0432\u044b\u0432\u0430\u044e "

    invoke-virtual {v12, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v12}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-interface {v5, v0}, Lru/stalker/anomaly/GameDownload$Listener;->onStatus(Ljava/lang/String;)V

    goto :goto_6

    :cond_b
    move-object/from16 p1, v0

    :goto_6
    if-eqz v11, :cond_c

    .line 905
    invoke-static {v4}, Lru/stalker/anomaly/GameDownload;->partOf(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    move-object v12, v0

    goto :goto_7

    :cond_c
    move-object/from16 v12, v16

    :goto_7
    if-eqz v11, :cond_d

    .line 906
    new-instance v0, Ljava/io/FileOutputStream;

    invoke-direct {v0, v12}, Ljava/io/FileOutputStream;-><init>(Ljava/io/File;)V
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_0

    move-object/from16 v20, v4

    move-object v4, v0

    move-object/from16 v0, v20

    goto :goto_8

    :cond_d
    move-object v0, v4

    move-object/from16 v4, v16

    .line 907
    :goto_8
    :try_start_6
    new-instance v5, Ljava/util/zip/CRC32;

    invoke-direct {v5}, Ljava/util/zip/CRC32;-><init>()V
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_7

    if-nez v0, :cond_e

    move-object/from16 v6, p1

    goto :goto_9

    .line 910
    :cond_e
    :try_start_7
    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v6
    :try_end_7
    .catch Ljava/io/IOException; {:try_start_7 .. :try_end_7} :catch_1
    .catchall {:try_start_7 .. :try_end_7} :catchall_3

    :goto_9
    move-object/from16 v19, v10

    move/from16 p1, v11

    :try_start_8
    invoke-direct/range {v1 .. v8}, Lru/stalker/anomaly/GameDownload;->entryData(Lru/stalker/anomaly/GameDownload$Entry;Lru/stalker/anomaly/GameDownload$ZipStream;Ljava/io/OutputStream;Ljava/util/zip/CRC32;Ljava/lang/String;J)J

    move-result-wide v10
    :try_end_8
    .catch Ljava/io/IOException; {:try_start_8 .. :try_end_8} :catch_0
    .catchall {:try_start_8 .. :try_end_8} :catchall_2

    if-eqz v4, :cond_f

    .line 919
    :try_start_9
    invoke-virtual {v4}, Ljava/io/OutputStream;->close()V
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_1

    goto :goto_a

    :catchall_1
    move-exception v0

    move-object v2, v0

    move-object/from16 p1, v3

    goto/16 :goto_15

    :cond_f
    :goto_a
    if-eqz p1, :cond_17

    move-object/from16 p1, v3

    .line 922
    :try_start_a
    iget-wide v3, v2, Lru/stalker/anomaly/GameDownload$Entry;->usize:J

    cmp-long v3, v3, v17

    if-ltz v3, :cond_11

    iget-wide v3, v2, Lru/stalker/anomaly/GameDownload$Entry;->usize:J

    cmp-long v3, v10, v3

    if-nez v3, :cond_10

    goto :goto_b

    .line 923
    :cond_10
    new-instance v3, Ljava/io/IOException;

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    iget-wide v4, v2, Lru/stalker/anomaly/GameDownload$Entry;->usize:J

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ": "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v10, v11}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, " \u0431\u0430\u0439\u0442 \u0432\u043c\u0435\u0441\u0442\u043e "

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v4, v5}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v3

    .line 924
    :cond_11
    :goto_b
    iget-wide v3, v2, Lru/stalker/anomaly/GameDownload$Entry;->crc:J

    cmp-long v3, v3, v17

    if-eqz v3, :cond_13

    invoke-virtual {v5}, Ljava/util/zip/CRC32;->getValue()J

    move-result-wide v3

    iget-wide v5, v2, Lru/stalker/anomaly/GameDownload$Entry;->crc:J

    cmp-long v2, v3, v5

    if-nez v2, :cond_12

    goto :goto_c

    .line 925
    :cond_12
    new-instance v2, Lru/stalker/anomaly/GameDownload$Fatal;

    invoke-virtual {v0}, Ljava/io/File;->getName()Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, " \u0432 \u0430\u0440\u0445\u0438\u0432\u0435 \u043f\u043e\u0432\u0440\u0435\u0436\u0434\u0451\u043d (\u043d\u0435 \u0441\u0445\u043e\u0434\u0438\u0442\u0441\u044f \u043a\u043e\u043d\u0442\u0440\u043e\u043b\u044c\u043d\u0430\u044f \u0441\u0443\u043c\u043c\u0430). \u041f\u0435\u0440\u0435\u0437\u0430\u043b\u0435\u0439\u0442\u0435 zip."

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Lru/stalker/anomaly/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v2

    .line 926
    :cond_13
    :goto_c
    invoke-virtual {v0}, Ljava/io/File;->exists()Z

    move-result v2

    if-eqz v2, :cond_15

    invoke-virtual {v0}, Ljava/io/File;->delete()Z

    move-result v2

    if-eqz v2, :cond_14

    goto :goto_d

    :cond_14
    new-instance v2, Lru/stalker/anomaly/GameDownload$Fatal;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0437\u0430\u043c\u0435\u043d\u0438\u0442\u044c "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Lru/stalker/anomaly/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v2

    .line 927
    :cond_15
    :goto_d
    invoke-virtual {v12, v0}, Ljava/io/File;->renameTo(Ljava/io/File;)Z

    move-result v2

    if-eqz v2, :cond_16

    goto :goto_e

    :cond_16
    new-instance v2, Lru/stalker/anomaly/GameDownload$Fatal;

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Lru/stalker/anomaly/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v2
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_6

    :cond_17
    move-object/from16 p1, v3

    :goto_e
    move-object/from16 v3, p1

    move-wide/from16 v11, v17

    move-object/from16 v10, v19

    goto/16 :goto_2

    :catchall_2
    move-exception v0

    move-object/from16 p1, v3

    goto :goto_f

    :catch_0
    move-exception v0

    goto :goto_10

    :catchall_3
    move-exception v0

    move-object/from16 p1, v3

    move-object/from16 v19, v10

    :goto_f
    move-object/from16 v16, v4

    goto :goto_12

    :catch_1
    move-exception v0

    move-object/from16 v19, v10

    :goto_10
    move-object/from16 p1, v3

    if-eqz v4, :cond_18

    .line 912
    :try_start_b
    invoke-virtual {v4}, Ljava/io/OutputStream;->close()V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_4

    goto :goto_11

    :catchall_4
    move-exception v0

    goto :goto_f

    :cond_18
    :goto_11
    if-eqz v12, :cond_19

    .line 915
    :try_start_c
    invoke-static {v0}, Lru/stalker/anomaly/GameDownload;->noSpace(Ljava/io/IOException;)Z

    move-result v2

    if-eqz v2, :cond_19

    .line 916
    invoke-virtual {v12}, Ljava/io/File;->delete()Z

    .line 917
    :cond_19
    throw v0
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_5

    :catchall_5
    move-exception v0

    :goto_12
    if-eqz v16, :cond_1a

    .line 919
    :try_start_d
    invoke-virtual/range {v16 .. v16}, Ljava/io/OutputStream;->close()V

    .line 920
    :cond_1a
    throw v0

    :catch_2
    move-exception v0

    move-object/from16 p1, v3

    move-object/from16 v19, v10

    move-wide/from16 v17, v11

    cmp-long v2, v4, v13

    if-nez v2, :cond_1c

    cmp-long v2, v13, v17

    if-nez v2, :cond_1b

    goto :goto_13

    .line 895
    :cond_1b
    iget-object v0, v1, Lru/stalker/anomaly/GameDownload;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v9}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 896
    new-instance v0, Ljava/io/IOException;

    invoke-direct {v0, v15}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0

    .line 893
    :cond_1c
    :goto_13
    throw v0
    :try_end_d
    .catchall {:try_start_d .. :try_end_d} :catchall_6

    :catchall_6
    move-exception v0

    goto :goto_14

    :catchall_7
    move-exception v0

    move-object/from16 p1, v3

    move-object/from16 v19, v10

    :goto_14
    move-object v2, v0

    .line 884
    :goto_15
    :try_start_e
    invoke-virtual/range {p1 .. p1}, Lru/stalker/anomaly/GameDownload$ZipStream;->close()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_8

    goto :goto_16

    :catchall_8
    move-exception v0

    :try_start_f
    invoke-virtual {v2, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_16
    throw v2
    :try_end_f
    .catchall {:try_start_f .. :try_end_f} :catchall_9

    :catchall_9
    move-exception v0

    goto :goto_17

    :catchall_a
    move-exception v0

    move-object/from16 v19, v10

    .line 931
    :goto_17
    invoke-virtual/range {v19 .. v19}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 932
    throw v0

    :cond_1d
    move-object/from16 v19, v10

    .line 868
    invoke-virtual/range {v19 .. v19}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 869
    new-instance v0, Lru/stalker/anomaly/GameDownload$Fatal;

    const-string v2, "\u0412\u043c\u0435\u0441\u0442\u043e \u0430\u0440\u0445\u0438\u0432\u0430 \u043f\u0440\u0438\u0448\u043b\u0430 \u0432\u0435\u0431-\u0441\u0442\u0440\u0430\u043d\u0438\u0446\u0430. \u0414\u043b\u044f \u0413\u0443\u0433\u043b \u0414\u0438\u0441\u043a\u0430 \u043e\u0442\u043a\u0440\u043e\u0439\u0442\u0435 \u0434\u043e\u0441\u0442\u0443\u043f \u00ab\u0412\u0441\u0435\u043c, \u0443 \u043a\u043e\u0433\u043e \u0435\u0441\u0442\u044c \u0441\u0441\u044b\u043b\u043a\u0430\u00bb; \u0435\u0441\u043b\u0438 \u0434\u043e\u0441\u0442\u0443\u043f \u043e\u0442\u043a\u0440\u044b\u0442, \u0413\u0443\u0433\u043b \u043c\u043e\u0433 \u0432\u0440\u0435\u043c\u0435\u043d\u043d\u043e \u043e\u0433\u0440\u0430\u043d\u0438\u0447\u0438\u0442\u044c \u0441\u043a\u0430\u0447\u0438\u0432\u0430\u043d\u0438\u0435 \u2014 \u043f\u043e\u043f\u0440\u043e\u0431\u0443\u0439\u0442\u0435 \u043f\u043e\u0437\u0436\u0435 \u0438\u043b\u0438 \u042f\u043d\u0434\u0435\u043a\u0441 \u0414\u0438\u0441\u043a."

    invoke-direct {v0, v2}, Lru/stalker/anomaly/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v0
.end method

.method private target(Ljava/lang/String;)Ljava/io/File;
    .locals 2

    .line 133
    new-instance v0, Ljava/io/File;

    iget-object v1, p0, Lru/stalker/anomaly/GameDownload;->dir:Ljava/io/File;

    invoke-direct {v0, v1, p1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    .line 134
    invoke-virtual {v0}, Ljava/io/File;->getParentFile()Ljava/io/File;

    move-result-object p1

    if-eqz p1, :cond_0

    .line 135
    invoke-virtual {p1}, Ljava/io/File;->isDirectory()Z

    move-result v1

    if-nez v1, :cond_0

    .line 136
    invoke-virtual {p1}, Ljava/io/File;->mkdirs()Z

    :cond_0
    return-object v0
.end method

.method static targetOf(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    const/16 v0, 0x5c

    const/16 v1, 0x2f

    .line 118
    invoke-virtual {p0, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {p0, v0}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object p0

    .line 119
    const-string v0, "/"

    invoke-virtual {p0, v0}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v1

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    return-object v2

    .line 120
    :cond_0
    invoke-virtual {p0, v0}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p0

    .line 121
    array-length v0, p0

    add-int/lit8 v0, v0, -0x1

    aget-object p0, p0, v0

    .line 122
    const-string v0, ".*\\.db\\d"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_1

    return-object v2

    .line 123
    :cond_1
    const-string v0, "files.db0"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-nez v0, :cond_a

    const-string v0, "shaders.db0"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    if-eqz v0, :cond_2

    goto/16 :goto_2

    .line 124
    :cond_2
    const-string v0, "(ai|configs|scripts|spawns)\\.db\\d"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_3

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "db/configs/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 125
    :cond_3
    const-string v0, "level_"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_9

    const-string v0, "levels\\.db\\d"

    invoke-virtual {p0, v0}, Ljava/lang/String;->matches(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_4

    goto :goto_1

    .line 126
    :cond_4
    const-string v0, "anims"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_8

    const-string v0, "meshes"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_5

    goto :goto_0

    .line 127
    :cond_5
    const-string v0, "sounds"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_6

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "db/sounds/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 128
    :cond_6
    const-string v0, "textures"

    invoke-virtual {p0, v0}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_7

    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "db/textures/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    :cond_7
    return-object v2

    .line 126
    :cond_8
    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "db/meshes/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 125
    :cond_9
    :goto_1
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "db/levels/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 123
    :cond_a
    :goto_2
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "db/"

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private static totalLength(Ljava/net/HttpURLConnection;J)J
    .locals 6

    .line 1209
    const-string v0, "Content-Range"

    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_0

    const/16 v2, 0x2f

    .line 1211
    invoke-virtual {v1, v2}, Ljava/lang/String;->lastIndexOf(I)I

    move-result v2

    if-lez v2, :cond_0

    add-int/lit8 v2, v2, 0x1

    .line 1213
    :try_start_0
    invoke-virtual {v1, v2}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v1

    invoke-virtual {v1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide p0
    :try_end_0
    .catch Ljava/lang/NumberFormatException; {:try_start_0 .. :try_end_0} :catch_0

    return-wide p0

    .line 1216
    :catch_0
    :cond_0
    invoke-virtual {p0}, Ljava/net/HttpURLConnection;->getContentLengthLong()J

    move-result-wide v1

    const-wide/16 v3, 0x0

    cmp-long v5, v1, v3

    if-lez v5, :cond_2

    .line 1217
    invoke-virtual {p0, v0}, Ljava/net/HttpURLConnection;->getHeaderField(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p0

    if-eqz p0, :cond_1

    goto :goto_0

    :cond_1
    move-wide p1, v3

    :goto_0
    add-long/2addr v1, p1

    goto :goto_1

    :cond_2
    const-wide/16 v1, -0x1

    :goto_1
    return-wide v1
.end method

.method private static trimLinkTail(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 194
    invoke-virtual {p0}, Ljava/lang/String;->length()I

    move-result v0

    :goto_0
    if-lez v0, :cond_0

    add-int/lit8 v1, v0, -0x1

    .line 195
    invoke-virtual {p0, v1}, Ljava/lang/String;->charAt(I)C

    move-result v1

    const-string v2, ".,;:!?)]}\u00bb\"\'"

    invoke-virtual {v2, v1}, Ljava/lang/String;->indexOf(I)I

    move-result v1

    if-ltz v1, :cond_0

    add-int/lit8 v0, v0, -0x1

    goto :goto_0

    :cond_0
    const/4 v1, 0x0

    .line 196
    invoke-virtual {p0, v1, v0}, Ljava/lang/String;->substring(II)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private unpackFolder(Lru/stalker/anomaly/GameDownload$Item;Lru/stalker/anomaly/SevenZip$Folder;Ljava/lang/String;JJ)V
    .locals 26
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    move-object/from16 v1, p0

    move-object/from16 v10, p2

    move-object/from16 v11, p3

    .line 608
    new-instance v12, Ljava/util/ArrayList;

    iget-object v0, v10, Lru/stalker/anomaly/SevenZip$Folder;->files:Ljava/util/List;

    invoke-direct {v12, v0}, Ljava/util/ArrayList;-><init>(Ljava/util/Collection;)V

    .line 609
    new-instance v0, Lru/stalker/anomaly/GameDownload$$ExternalSyntheticLambda1;

    invoke-direct {v0}, Lru/stalker/anomaly/GameDownload$$ExternalSyntheticLambda1;-><init>()V

    invoke-static {v12, v0}, Ljava/util/Collections;->sort(Ljava/util/List;Ljava/util/Comparator;)V

    const/4 v13, 0x0

    move v14, v13

    .line 612
    :goto_0
    invoke-direct {v1}, Lru/stalker/anomaly/GameDownload;->check()V

    .line 616
    iget-object v0, v1, Lru/stalker/anomaly/GameDownload;->prefs:Landroid/content/SharedPreferences;

    const/4 v2, 0x0

    invoke-interface {v0, v11, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    const/4 v3, -0x1

    const/4 v6, 0x1

    if-eqz v0, :cond_4

    .line 618
    const-string v7, ":"

    invoke-virtual {v0, v7}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v0

    .line 620
    :try_start_0
    aget-object v7, v0, v13

    const-string v8, "s"

    invoke-virtual {v7, v8}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    .line 621
    aget-object v8, v0, v7

    invoke-static {v8}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v8

    if-eqz v7, :cond_0

    const/4 v15, 0x2

    goto :goto_1

    :cond_0
    move v15, v6

    .line 622
    :goto_1
    aget-object v15, v0, v15

    invoke-static {v15}, Ljava/lang/Long;->parseLong(Ljava/lang/String;)J

    move-result-wide v15

    if-eqz v7, :cond_3

    .line 624
    array-length v7, v0

    const/4 v2, 0x3

    if-le v7, v2, :cond_1

    aget-object v0, v0, v2

    invoke-static {v0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result v3

    .line 625
    :cond_1
    invoke-static {v10}, Lru/stalker/anomaly/SevenZip;->newDecoder(Lru/stalker/anomaly/SevenZip$Folder;)Lru/stalker/anomaly/LzmaDecoder;

    move-result-object v0

    .line 626
    new-instance v2, Ljava/io/DataInputStream;

    new-instance v7, Ljava/io/BufferedInputStream;

    new-instance v4, Ljava/io/FileInputStream;

    .line 627
    invoke-direct {v1, v11, v3}, Lru/stalker/anomaly/GameDownload;->snapshotFile(Ljava/lang/String;I)Ljava/io/File;

    move-result-object v5

    invoke-direct {v4, v5}, Ljava/io/FileInputStream;-><init>(Ljava/io/File;)V

    const/high16 v5, 0x100000

    invoke-direct {v7, v4, v5}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V

    invoke-direct {v2, v7}, Ljava/io/DataInputStream;-><init>(Ljava/io/InputStream;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 628
    :try_start_1
    invoke-virtual {v0, v2}, Lru/stalker/anomaly/LzmaDecoder;->load(Ljava/io/DataInputStream;)V
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    .line 629
    :try_start_2
    invoke-virtual {v2}, Ljava/io/DataInputStream;->close()V

    .line 630
    iget-wide v4, v0, Lru/stalker/anomaly/LzmaDecoder;->total:J

    cmp-long v2, v4, v15

    if-nez v2, :cond_2

    move-object v2, v0

    goto :goto_3

    :cond_2
    new-instance v0, Ljava/io/IOException;

    const-string v2, "\u0441\u043e\u0441\u0442\u043e\u044f\u043d\u0438\u0435 \u043d\u0435 \u0441\u0445\u043e\u0434\u0438\u0442\u0441\u044f"

    invoke-direct {v0, v2}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :catchall_0
    move-exception v0

    move-object v4, v0

    .line 626
    :try_start_3
    invoke-virtual {v2}, Ljava/io/DataInputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_2

    :catchall_1
    move-exception v0

    :try_start_4
    invoke-virtual {v4, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_2
    throw v4
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :cond_3
    const/4 v2, 0x0

    :goto_3
    move-object/from16 v17, v2

    move-wide/from16 v18, v8

    move-wide v7, v15

    goto :goto_4

    .line 636
    :catch_0
    iget-object v0, v1, Lru/stalker/anomaly/GameDownload;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v11}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    :cond_4
    const-wide/16 v7, 0x0

    const/16 v17, 0x0

    const-wide/16 v18, 0x0

    .line 639
    :goto_4
    new-instance v9, Lru/stalker/anomaly/GameDownload$FolderWriter;

    invoke-direct {v9, v1, v12}, Lru/stalker/anomaly/GameDownload$FolderWriter;-><init>(Lru/stalker/anomaly/GameDownload;Ljava/util/List;)V

    .line 640
    new-array v15, v6, [J

    aput-wide v7, v15, v13

    .line 641
    new-array v0, v6, [J

    aput-wide v7, v0, v13

    .line 642
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v4

    new-array v2, v6, [J

    aput-wide v4, v2, v13

    .line 643
    filled-new-array {v3}, [I

    move-result-object v16

    .line 645
    :try_start_5
    invoke-virtual {v9, v7, v8}, Lru/stalker/anomaly/GameDownload$FolderWriter;->seek(J)Z

    move-result v3

    if-nez v3, :cond_5

    .line 647
    iget-object v0, v1, Lru/stalker/anomaly/GameDownload;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {v0}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0, v11}, Landroid/content/SharedPreferences$Editor;->remove(Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 648
    invoke-virtual {v9}, Lru/stalker/anomaly/GameDownload$FolderWriter;->close()V

    goto/16 :goto_0

    :cond_5
    move-object v6, v2

    .line 653
    invoke-direct/range {p0 .. p1}, Lru/stalker/anomaly/GameDownload;->urlFor(Lru/stalker/anomaly/GameDownload$Item;)Ljava/lang/String;

    move-result-object v2

    iget-wide v3, v10, Lru/stalker/anomaly/SevenZip$Folder;->packPos:J
    :try_end_5
    .catch Lru/stalker/anomaly/GameDownload$Cancelled; {:try_start_5 .. :try_end_5} :catch_7
    .catch Lru/stalker/anomaly/GameDownload$Fatal; {:try_start_5 .. :try_end_5} :catch_6
    .catch Ljava/io/IOException; {:try_start_5 .. :try_end_5} :catch_5

    add-long v3, v3, v18

    move/from16 v20, v13

    move/from16 v21, v14

    :try_start_6
    iget-wide v13, v10, Lru/stalker/anomaly/SevenZip$Folder;->packSize:J

    sub-long v13, v13, v18

    move-wide/from16 v24, v13

    move-object v13, v6

    move-wide/from16 v5, v24

    invoke-direct/range {v1 .. v6}, Lru/stalker/anomaly/GameDownload;->rangeStream(Ljava/lang/String;JJ)Ljava/io/InputStream;

    move-result-object v14
    :try_end_6
    .catch Lru/stalker/anomaly/GameDownload$Cancelled; {:try_start_6 .. :try_end_6} :catch_7
    .catch Lru/stalker/anomaly/GameDownload$Fatal; {:try_start_6 .. :try_end_6} :catch_6
    .catch Ljava/io/IOException; {:try_start_6 .. :try_end_6} :catch_4

    .line 654
    :try_start_7
    new-instance v2, Lru/stalker/anomaly/GameDownload$2;

    move-object v5, v0

    move-object v0, v2

    new-instance v2, Ljava/io/BufferedInputStream;

    const/high16 v1, 0x40000

    invoke-direct {v2, v14, v1}, Ljava/io/BufferedInputStream;-><init>(Ljava/io/InputStream;I)V
    :try_end_7
    .catchall {:try_start_7 .. :try_end_7} :catchall_7

    move-wide/from16 v3, v18

    move-wide/from16 v18, v7

    move-wide v6, v3

    move-object/from16 v1, p0

    move-object/from16 v22, v5

    move-object v3, v9

    move-wide/from16 v4, p4

    move-wide/from16 v8, p6

    :try_start_8
    invoke-direct/range {v0 .. v9}, Lru/stalker/anomaly/GameDownload$2;-><init>(Lru/stalker/anomaly/GameDownload;Ljava/io/InputStream;Lru/stalker/anomaly/GameDownload$FolderWriter;JJJ)V
    :try_end_8
    .catchall {:try_start_8 .. :try_end_8} :catchall_6

    move-object/from16 v23, v0

    move-object v2, v3

    move-wide v8, v6

    .line 674
    :try_start_9
    new-instance v0, Lru/stalker/anomaly/GameDownload$3;
    :try_end_9
    .catchall {:try_start_9 .. :try_end_9} :catchall_5

    move-object/from16 v1, p0

    move-object v4, v11

    move-object v6, v13

    move-object v3, v15

    move-object/from16 v7, v16

    move-object/from16 v5, v22

    :try_start_a
    invoke-direct/range {v0 .. v7}, Lru/stalker/anomaly/GameDownload$3;-><init>(Lru/stalker/anomaly/GameDownload;Lru/stalker/anomaly/GameDownload$FolderWriter;[JLjava/lang/String;[J[J[I)V
    :try_end_a
    .catchall {:try_start_a .. :try_end_a} :catchall_4

    move-object v11, v1

    move-object v15, v2

    move-object/from16 v16, v3

    move-object v13, v4

    if-eqz v17, :cond_6

    move-object v6, v0

    move-wide v3, v8

    move-object v1, v10

    move-object/from16 v5, v17

    move-object/from16 v2, v23

    .line 710
    :try_start_b
    invoke-static/range {v1 .. v6}, Lru/stalker/anomaly/SevenZip;->resumeFolder(Lru/stalker/anomaly/SevenZip$Folder;Ljava/io/InputStream;JLru/stalker/anomaly/LzmaDecoder;Lru/stalker/anomaly/SevenZip$FolderSink;)V
    :try_end_b
    .catchall {:try_start_b .. :try_end_b} :catchall_2

    goto :goto_5

    :catchall_2
    move-exception v0

    goto :goto_6

    :cond_6
    move-object v7, v0

    move-wide v3, v8

    move-object v1, v10

    move-wide/from16 v5, v18

    move-object/from16 v2, v23

    .line 711
    :try_start_c
    invoke-static/range {v1 .. v7}, Lru/stalker/anomaly/SevenZip;->decodeFolderFrom(Lru/stalker/anomaly/SevenZip$Folder;Ljava/io/InputStream;JJLru/stalker/anomaly/SevenZip$FolderSink;)V
    :try_end_c
    .catchall {:try_start_c .. :try_end_c} :catchall_3

    :goto_5
    if-eqz v14, :cond_7

    .line 712
    :try_start_d
    invoke-virtual {v14}, Ljava/io/InputStream;->close()V

    .line 713
    :cond_7
    invoke-virtual {v15}, Lru/stalker/anomaly/GameDownload$FolderWriter;->finish()V

    .line 714
    invoke-direct {v11, v13}, Lru/stalker/anomaly/GameDownload;->deleteSnapshots(Ljava/lang/String;)V
    :try_end_d
    .catch Lru/stalker/anomaly/GameDownload$Cancelled; {:try_start_d .. :try_end_d} :catch_3
    .catch Lru/stalker/anomaly/GameDownload$Fatal; {:try_start_d .. :try_end_d} :catch_2
    .catch Ljava/io/IOException; {:try_start_d .. :try_end_d} :catch_1

    return-void

    :catchall_3
    move-exception v0

    move-wide/from16 v18, v5

    goto :goto_6

    :catchall_4
    move-exception v0

    move-object v11, v1

    move-object v15, v2

    move-object/from16 v16, v3

    move-object v13, v4

    goto :goto_6

    :catchall_5
    move-exception v0

    move-object v13, v11

    move-object/from16 v16, v15

    move-object/from16 v11, p0

    move-object v15, v2

    goto :goto_6

    :catchall_6
    move-exception v0

    move-object v13, v11

    move-object/from16 v16, v15

    move-object v11, v1

    move-object v15, v3

    goto :goto_6

    :catchall_7
    move-exception v0

    move-wide/from16 v18, v7

    move-object v13, v11

    move-object/from16 v16, v15

    move-object/from16 v11, p0

    move-object v15, v9

    :goto_6
    move-object v1, v0

    if-eqz v14, :cond_8

    .line 653
    :try_start_e
    invoke-virtual {v14}, Ljava/io/InputStream;->close()V
    :try_end_e
    .catchall {:try_start_e .. :try_end_e} :catchall_8

    goto :goto_7

    :catchall_8
    move-exception v0

    :try_start_f
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_8
    :goto_7
    throw v1
    :try_end_f
    .catch Lru/stalker/anomaly/GameDownload$Cancelled; {:try_start_f .. :try_end_f} :catch_3
    .catch Lru/stalker/anomaly/GameDownload$Fatal; {:try_start_f .. :try_end_f} :catch_2
    .catch Ljava/io/IOException; {:try_start_f .. :try_end_f} :catch_1

    :catch_1
    move-exception v0

    goto :goto_8

    :catch_2
    move-exception v0

    goto :goto_b

    :catch_3
    move-exception v0

    goto :goto_b

    :catch_4
    move-exception v0

    move-wide/from16 v18, v7

    move-object v13, v11

    move-object/from16 v16, v15

    move-object v11, v1

    move-object v15, v9

    goto :goto_8

    :catch_5
    move-exception v0

    move-wide/from16 v18, v7

    move/from16 v20, v13

    move/from16 v21, v14

    move-object/from16 v16, v15

    move-object v15, v9

    move-object v13, v11

    move-object v11, v1

    .line 720
    :goto_8
    invoke-virtual {v15}, Lru/stalker/anomaly/GameDownload$FolderWriter;->close()V

    .line 721
    invoke-static {v0}, Lru/stalker/anomaly/GameDownload;->noSpace(Ljava/io/IOException;)Z

    move-result v1

    if-nez v1, :cond_a

    .line 722
    aget-wide v1, v16, v20

    cmp-long v1, v1, v18

    if-lez v1, :cond_9

    move/from16 v14, v20

    goto :goto_9

    :cond_9
    move/from16 v14, v21

    :goto_9
    add-int/lit8 v1, v14, 0x1

    .line 723
    invoke-direct {v11, v14, v0}, Lru/stalker/anomaly/GameDownload;->retryPause(ILjava/io/IOException;)V

    move-object/from16 v10, p2

    move v14, v1

    move-object v1, v11

    move-object v11, v13

    move/from16 v13, v20

    goto/16 :goto_0

    .line 721
    :cond_a
    new-instance v0, Lru/stalker/anomaly/GameDownload$Fatal;

    const-string v1, "\u041d\u0430 \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0435 \u0437\u0430\u043a\u043e\u043d\u0447\u0438\u043b\u043e\u0441\u044c \u043c\u0435\u0441\u0442\u043e. \u041e\u0441\u0432\u043e\u0431\u043e\u0434\u0438\u0442\u0435 \u043c\u0435\u0441\u0442\u043e \u0438 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u00ab\u0421\u043a\u0430\u0447\u0430\u0442\u044c\u00bb \u2014 \u0437\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u043f\u0440\u043e\u0434\u043e\u043b\u0436\u0438\u0442\u0441\u044f."

    invoke-direct {v0, v1}, Lru/stalker/anomaly/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v0

    :catch_6
    move-exception v0

    goto :goto_a

    :catch_7
    move-exception v0

    :goto_a
    move-object v11, v1

    move-object v15, v9

    .line 717
    :goto_b
    invoke-virtual {v15}, Lru/stalker/anomaly/GameDownload$FolderWriter;->close()V

    .line 718
    throw v0
.end method

.method private urlFor(Lru/stalker/anomaly/GameDownload$Item;)Ljava/lang/String;
    .locals 3
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 1093
    iget-object v0, p0, Lru/stalker/anomaly/GameDownload;->yandexKey:Ljava/lang/String;

    if-nez v0, :cond_0

    iget-object p1, p1, Lru/stalker/anomaly/GameDownload$Item;->url:Ljava/lang/String;

    return-object p1

    .line 1094
    :cond_0
    invoke-static {v0}, Lru/stalker/anomaly/GameDownload;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p1, Lru/stalker/anomaly/GameDownload$Item;->path:Ljava/lang/String;

    if-eqz v1, :cond_2

    iget-object v1, p1, Lru/stalker/anomaly/GameDownload$Item;->path:Ljava/lang/String;

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_1

    goto :goto_0

    :cond_1
    iget-object p1, p1, Lru/stalker/anomaly/GameDownload$Item;->path:Ljava/lang/String;

    invoke-static {p1}, Lru/stalker/anomaly/GameDownload;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "&path="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_1

    :cond_2
    :goto_0
    const-string p1, ""

    :goto_1
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "https://cloud-api.yandex.net/v1/disk/public/resources/download?public_key="

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    .line 1095
    invoke-direct {p0, p1}, Lru/stalker/anomaly/GameDownload;->yandexJson(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    const-string v0, "href"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p1

    .line 1096
    invoke-virtual {p1}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_3

    return-object p1

    :cond_3
    new-instance p1, Ljava/io/IOException;

    const-string v0, "\u042f\u043d\u0434\u0435\u043a\u0441 \u0414\u0438\u0441\u043a \u043d\u0435 \u0432\u044b\u0434\u0430\u043b \u0441\u0441\u044b\u043b\u043a\u0443 \u043d\u0430 \u0444\u0430\u0439\u043b"

    invoke-direct {p1, v0}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw p1
.end method

.method private yandexDir(Lorg/json/JSONObject;Ljava/util/List;I)Lru/stalker/anomaly/GameDownload$Item;
    .locals 12
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "(",
            "Lorg/json/JSONObject;",
            "Ljava/util/List<",
            "Lru/stalker/anomaly/GameDownload$Item;",
            ">;I)",
            "Lru/stalker/anomaly/GameDownload$Item;"
        }
    .end annotation

    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 234
    const-string v0, "_embedded"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optJSONObject(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object p1

    const/4 v0, 0x0

    if-nez p1, :cond_0

    move-object p1, v0

    goto :goto_0

    .line 235
    :cond_0
    const-string v1, "items"

    invoke-virtual {p1, v1}, Lorg/json/JSONObject;->optJSONArray(Ljava/lang/String;)Lorg/json/JSONArray;

    move-result-object p1

    :goto_0
    if-nez p1, :cond_1

    return-object v0

    .line 238
    :cond_1
    new-instance v1, Ljava/util/ArrayList;

    invoke-direct {v1}, Ljava/util/ArrayList;-><init>()V

    const/4 v2, 0x0

    move-object v3, v0

    .line 239
    :goto_1
    invoke-virtual {p1}, Lorg/json/JSONArray;->length()I

    move-result v4

    if-ge v2, v4, :cond_7

    .line 240
    invoke-virtual {p1, v2}, Lorg/json/JSONArray;->optJSONObject(I)Lorg/json/JSONObject;

    move-result-object v4

    if-nez v4, :cond_2

    goto/16 :goto_2

    .line 242
    :cond_2
    const-string v5, "name"

    invoke-virtual {v4, v5}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const-string v6, "type"

    invoke-virtual {v4, v6}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-string v7, "path"

    invoke-virtual {v4, v7}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v7

    .line 243
    sget-object v8, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v5, v8}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v8

    .line 244
    const-string v9, "dir"

    invoke-virtual {v9, v6}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v6

    if-eqz v6, :cond_3

    .line 245
    const-string v4, "bin"

    invoke-virtual {v8, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_6

    const-string v4, "appdata"

    invoke-virtual {v8, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_6

    const-string v4, "tools"

    invoke-virtual {v8, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_6

    const-string v4, "gamedata"

    invoke-virtual {v8, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_6

    const-string v4, "mods"

    .line 246
    invoke-virtual {v8, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_6

    const-string v4, "addons"

    invoke-virtual {v8, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_6

    const-string v4, "openxray"

    invoke-virtual {v8, v4}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v4

    if-nez v4, :cond_6

    invoke-interface {v1, v7}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    .line 249
    :cond_3
    const-string v6, "^disk:"

    const-string v9, ""

    invoke-virtual {v7, v6, v9}, Ljava/lang/String;->replaceFirst(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    invoke-static {v6}, Lru/stalker/anomaly/GameDownload;->targetOf(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v6

    const-wide/16 v9, -0x1

    .line 250
    const-string v11, "size"

    if-eqz v6, :cond_4

    .line 251
    new-instance v5, Lru/stalker/anomaly/GameDownload$Item;

    invoke-direct {v5, v0}, Lru/stalker/anomaly/GameDownload$Item;-><init>(Lru/stalker/anomaly/GameDownload-IA;)V

    .line 252
    iput-object v6, v5, Lru/stalker/anomaly/GameDownload$Item;->name:Ljava/lang/String;

    .line 253
    invoke-virtual {v4, v11, v9, v10}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v8

    iput-wide v8, v5, Lru/stalker/anomaly/GameDownload$Item;->size:J

    .line 254
    iput-object v7, v5, Lru/stalker/anomaly/GameDownload$Item;->path:Ljava/lang/String;

    .line 255
    invoke-interface {p2, v5}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_2

    :cond_4
    if-nez v3, :cond_6

    .line 256
    const-string v6, ".zip"

    invoke-virtual {v8, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-nez v6, :cond_5

    const-string v6, ".7z"

    invoke-virtual {v8, v6}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v6

    if-eqz v6, :cond_6

    .line 257
    :cond_5
    new-instance v3, Lru/stalker/anomaly/GameDownload$Item;

    invoke-direct {v3, v0}, Lru/stalker/anomaly/GameDownload$Item;-><init>(Lru/stalker/anomaly/GameDownload-IA;)V

    .line 258
    iput-object v5, v3, Lru/stalker/anomaly/GameDownload$Item;->name:Ljava/lang/String;

    .line 259
    invoke-virtual {v4, v11, v9, v10}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;J)J

    move-result-wide v4

    iput-wide v4, v3, Lru/stalker/anomaly/GameDownload$Item;->size:J

    .line 260
    iput-object v7, v3, Lru/stalker/anomaly/GameDownload$Item;->path:Ljava/lang/String;

    :cond_6
    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto/16 :goto_1

    :cond_7
    const/4 p1, 0x3

    if-ge p3, p1, :cond_9

    .line 264
    invoke-interface {v1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    :cond_8
    :goto_3
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result v0

    if-eqz v0, :cond_9

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/String;

    .line 265
    iget-object v1, p0, Lru/stalker/anomaly/GameDownload;->yandexKey:Ljava/lang/String;

    invoke-static {v1}, Lru/stalker/anomaly/GameDownload;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v1

    invoke-static {v0}, Lru/stalker/anomaly/GameDownload;->enc(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v4, "https://cloud-api.yandex.net/v1/disk/public/resources?limit=1000&public_key="

    invoke-direct {v2, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v1, "&path="

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {p0, v0}, Lru/stalker/anomaly/GameDownload;->yandexJson(Ljava/lang/String;)Lorg/json/JSONObject;

    move-result-object v0

    add-int/lit8 v1, p3, 0x1

    .line 266
    invoke-direct {p0, v0, p2, v1}, Lru/stalker/anomaly/GameDownload;->yandexDir(Lorg/json/JSONObject;Ljava/util/List;I)Lru/stalker/anomaly/GameDownload$Item;

    move-result-object v0

    if-nez v3, :cond_8

    move-object v3, v0

    goto :goto_3

    :cond_9
    return-object v3
.end method

.method private yandexJson(Ljava/lang/String;)Lorg/json/JSONObject;
    .locals 5
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    const-wide/16 v0, 0x0

    .line 1103
    :try_start_0
    invoke-direct {p0, p1, v0, v1}, Lru/stalker/anomaly/GameDownload;->open(Ljava/lang/String;J)Ljava/net/HttpURLConnection;

    move-result-object p1
    :try_end_0
    .catch Lru/stalker/anomaly/GameDownload$HttpError; {:try_start_0 .. :try_end_0} :catch_1

    .line 1111
    :try_start_1
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->getInputStream()Ljava/io/InputStream;

    move-result-object v0
    :try_end_1
    .catch Lorg/json/JSONException; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_2

    .line 1112
    :try_start_2
    invoke-static {v0}, Lru/stalker/anomaly/GameDownload;->readAll(Ljava/io/InputStream;)[B

    move-result-object v1

    .line 1113
    new-instance v2, Lorg/json/JSONObject;

    new-instance v3, Ljava/lang/String;

    sget-object v4, Ljava/nio/charset/StandardCharsets;->UTF_8:Ljava/nio/charset/Charset;

    invoke-direct {v3, v1, v4}, Ljava/lang/String;-><init>([BLjava/nio/charset/Charset;)V

    invoke-direct {v2, v3}, Lorg/json/JSONObject;-><init>(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    if-eqz v0, :cond_0

    .line 1114
    :try_start_3
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catch Lorg/json/JSONException; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 1117
    :cond_0
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    return-object v2

    :catchall_0
    move-exception v1

    if-eqz v0, :cond_1

    .line 1111
    :try_start_4
    invoke-virtual {v0}, Ljava/io/InputStream;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception v0

    :try_start_5
    invoke-virtual {v1, v0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_1
    :goto_0
    throw v1
    :try_end_5
    .catch Lorg/json/JSONException; {:try_start_5 .. :try_end_5} :catch_0
    .catchall {:try_start_5 .. :try_end_5} :catchall_2

    :catchall_2
    move-exception v0

    goto :goto_1

    .line 1115
    :catch_0
    :try_start_6
    new-instance v0, Ljava/io/IOException;

    const-string v1, "\u043d\u0435\u043f\u043e\u043d\u044f\u0442\u043d\u044b\u0439 \u043e\u0442\u0432\u0435\u0442 \u042f\u043d\u0434\u0435\u043a\u0441 \u0414\u0438\u0441\u043a\u0430"

    invoke-direct {v0, v1}, Ljava/io/IOException;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_6
    .catchall {:try_start_6 .. :try_end_6} :catchall_2

    .line 1117
    :goto_1
    invoke-virtual {p1}, Ljava/net/HttpURLConnection;->disconnect()V

    .line 1118
    throw v0

    :catch_1
    move-exception p1

    .line 1105
    iget v0, p1, Lru/stalker/anomaly/GameDownload$HttpError;->code:I

    const/16 v1, 0x194

    if-eq v0, v1, :cond_5

    .line 1106
    iget v0, p1, Lru/stalker/anomaly/GameDownload$HttpError;->code:I

    const/16 v1, 0x190

    if-eq v0, v1, :cond_4

    .line 1108
    iget v0, p1, Lru/stalker/anomaly/GameDownload$HttpError;->code:I

    const/16 v1, 0x193

    if-eq v0, v1, :cond_3

    iget v0, p1, Lru/stalker/anomaly/GameDownload$HttpError;->code:I

    const/16 v1, 0x19a

    if-ne v0, v1, :cond_2

    goto :goto_2

    .line 1109
    :cond_2
    throw p1

    .line 1108
    :cond_3
    :goto_2
    new-instance v0, Lru/stalker/anomaly/GameDownload$Fatal;

    iget p1, p1, Lru/stalker/anomaly/GameDownload$HttpError;->code:I

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u042f\u043d\u0434\u0435\u043a\u0441 \u0414\u0438\u0441\u043a \u0437\u0430\u043a\u0440\u044b\u043b \u0434\u043e\u0441\u0442\u0443\u043f \u043a \u0441\u0441\u044b\u043b\u043a\u0435 ("

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, ")."

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-direct {v0, p1}, Lru/stalker/anomaly/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v0

    .line 1106
    :cond_4
    new-instance p1, Lru/stalker/anomaly/GameDownload$Fatal;

    const-string v0, "\u042d\u0442\u043e \u0441\u0441\u044b\u043b\u043a\u0430 \u043d\u0430 \u0432\u0430\u0448 \u043b\u0438\u0447\u043d\u044b\u0439 \u0414\u0438\u0441\u043a, \u0430 \u043d\u0435 \u043f\u0443\u0431\u043b\u0438\u0447\u043d\u0430\u044f. \u0412 \u042f\u043d\u0434\u0435\u043a\u0441 \u0414\u0438\u0441\u043a\u0435 \u043d\u0430\u0436\u043c\u0438\u0442\u0435 \u043d\u0430 \u043f\u0430\u043f\u043a\u0435 \u00ab\u041f\u043e\u0434\u0435\u043b\u0438\u0442\u044c\u0441\u044f\u00bb \u2192 \u00ab\u0421\u043a\u043e\u043f\u0438\u0440\u043e\u0432\u0430\u0442\u044c \u0441\u0441\u044b\u043b\u043a\u0443\u00bb \u0438 \u0432\u0441\u0442\u0430\u0432\u044c\u0442\u0435 \u0435\u0451 \u0441\u044e\u0434\u0430."

    invoke-direct {p1, v0}, Lru/stalker/anomaly/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw p1

    .line 1105
    :cond_5
    new-instance p1, Lru/stalker/anomaly/GameDownload$Fatal;

    const-string v0, "\u042f\u043d\u0434\u0435\u043a\u0441 \u0414\u0438\u0441\u043a \u043d\u0435 \u043d\u0430\u0448\u0451\u043b \u0444\u0430\u0439\u043b \u043f\u043e \u0441\u0441\u044b\u043b\u043a\u0435. \u041f\u0440\u043e\u0432\u0435\u0440\u044c\u0442\u0435, \u0447\u0442\u043e \u0441\u0441\u044b\u043b\u043a\u0430 \u043f\u0443\u0431\u043b\u0438\u0447\u043d\u0430\u044f \u0438 \u043d\u0435 \u0443\u0434\u0430\u043b\u0435\u043d\u0430."

    invoke-direct {p1, v0}, Lru/stalker/anomaly/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw p1
.end method


# virtual methods
.method abort()V
    .locals 2

    .line 112
    iget-object v0, p0, Lru/stalker/anomaly/GameDownload;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 113
    iget-object v0, p0, Lru/stalker/anomaly/GameDownload;->active:Ljava/net/HttpURLConnection;

    if-eqz v0, :cond_0

    .line 114
    invoke-virtual {v0}, Ljava/net/HttpURLConnection;->disconnect()V

    :cond_0
    return-void
.end method

.method synthetic lambda$download7z$0$ru-stalker-anomaly-GameDownload(Ljava/lang/String;JJ)Ljava/io/InputStream;
    .locals 0
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 511
    invoke-direct/range {p0 .. p5}, Lru/stalker/anomaly/GameDownload;->rangeStream(Ljava/lang/String;JJ)Ljava/io/InputStream;

    move-result-object p1

    return-object p1
.end method

.method run()V
    .locals 6
    .annotation system Ldalvik/annotation/Throws;
        value = {
            Ljava/io/IOException;
        }
    .end annotation

    .line 145
    iget-object v0, p0, Lru/stalker/anomaly/GameDownload;->dir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->isDirectory()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/anomaly/GameDownload;->dir:Ljava/io/File;

    invoke-virtual {v0}, Ljava/io/File;->mkdirs()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    :cond_0
    new-instance v0, Lru/stalker/anomaly/GameDownload$Fatal;

    iget-object v1, p0, Lru/stalker/anomaly/GameDownload;->dir:Ljava/io/File;

    invoke-static {v1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v1

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u041d\u0435 \u0443\u0434\u0430\u043b\u043e\u0441\u044c \u0441\u043e\u0437\u0434\u0430\u0442\u044c \u043f\u0430\u043f\u043a\u0443 "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-direct {v0, v1}, Lru/stalker/anomaly/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v0

    .line 146
    :cond_1
    :goto_0
    iget-object v0, p0, Lru/stalker/anomaly/GameDownload;->ui:Lru/stalker/anomaly/GameDownload$Listener;

    const-string v1, "\u041f\u0440\u043e\u0432\u0435\u0440\u044f\u044e \u0441\u0441\u044b\u043b\u043a\u0443\u2026"

    invoke-interface {v0, v1}, Lru/stalker/anomaly/GameDownload$Listener;->onStatus(Ljava/lang/String;)V

    .line 147
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    const/4 v1, 0x0

    move v2, v1

    .line 150
    :goto_1
    invoke-direct {p0}, Lru/stalker/anomaly/GameDownload;->check()V

    .line 152
    :try_start_0
    invoke-interface {v0}, Ljava/util/List;->clear()V

    .line 153
    invoke-direct {p0, v0}, Lru/stalker/anomaly/GameDownload;->resolve(Ljava/util/List;)Lru/stalker/anomaly/GameDownload$Item;

    move-result-object v2
    :try_end_0
    .catch Lru/stalker/anomaly/GameDownload$Cancelled; {:try_start_0 .. :try_end_0} :catch_2
    .catch Lru/stalker/anomaly/GameDownload$Fatal; {:try_start_0 .. :try_end_0} :catch_1
    .catch Ljava/io/IOException; {:try_start_0 .. :try_end_0} :catch_0

    if-eqz v2, :cond_3

    .line 163
    iget-object v3, v2, Lru/stalker/anomaly/GameDownload$Item;->name:Ljava/lang/String;

    sget-object v4, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    invoke-virtual {v3, v4}, Ljava/lang/String;->toLowerCase(Ljava/util/Locale;)Ljava/lang/String;

    move-result-object v3

    const-string v4, ".7z"

    invoke-virtual {v3, v4}, Ljava/lang/String;->endsWith(Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_3

    .line 164
    invoke-direct {p0, v2}, Lru/stalker/anomaly/GameDownload;->download7z(Lru/stalker/anomaly/GameDownload$Item;)V

    .line 165
    iget-object v0, p0, Lru/stalker/anomaly/GameDownload;->dir:Ljava/io/File;

    invoke-static {v0}, Lru/stalker/anomaly/GameFiles;->missingArchives(Ljava/io/File;)Ljava/util/List;

    move-result-object v0

    .line 166
    invoke-interface {v0}, Ljava/util/List;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_2

    goto :goto_2

    :cond_2
    new-instance v2, Lru/stalker/anomaly/GameDownload$Fatal;

    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v3

    const/4 v4, 0x6

    .line 167
    invoke-interface {v0}, Ljava/util/List;->size()I

    move-result v5

    invoke-static {v4, v5}, Ljava/lang/Math;->min(II)I

    move-result v4

    invoke-interface {v0, v1, v4}, Ljava/util/List;->subList(II)Ljava/util/List;

    move-result-object v0

    const-string v1, ", "

    invoke-static {v1, v0}, Ljava/lang/String;->join(Ljava/lang/CharSequence;Ljava/lang/Iterable;)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v4, "\u0420\u0430\u0441\u043f\u0430\u043a\u043e\u0432\u043a\u0430 \u0437\u0430\u043a\u043e\u043d\u0447\u0438\u043b\u0430\u0441\u044c, \u043d\u043e \u043d\u0435 \u0445\u0432\u0430\u0442\u0430\u0435\u0442 \u0430\u0440\u0445\u0438\u0432\u043e\u0432: "

    invoke-direct {v1, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, " ("

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "). \u041d\u0443\u0436\u0435\u043d \u043f\u043e\u043b\u043d\u044b\u0439 \u0430\u0440\u0445\u0438\u0432 \u00ab\u0410\u043d\u043e\u043c\u0430\u043b\u0438\u0438\u00bb 1.5.3."

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v2, v0}, Lru/stalker/anomaly/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v2

    :cond_3
    if-eqz v2, :cond_4

    .line 169
    invoke-direct {p0, v2}, Lru/stalker/anomaly/GameDownload;->downloadZip(Lru/stalker/anomaly/GameDownload$Item;)V

    goto :goto_2

    .line 170
    :cond_4
    invoke-direct {p0, v0}, Lru/stalker/anomaly/GameDownload;->downloadFolder(Ljava/util/List;)V

    .line 171
    :goto_2
    iget-object v0, p0, Lru/stalker/anomaly/GameDownload;->dir:Ljava/io/File;

    invoke-static {v0}, Lru/stalker/anomaly/GameFiles;->checkArchives(Ljava/io/File;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_5

    return-void

    .line 173
    :cond_5
    new-instance v1, Lru/stalker/anomaly/GameDownload$Fatal;

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u0437\u0430\u043a\u043e\u043d\u0447\u0438\u043b\u0430\u0441\u044c, \u043d\u043e \u043d\u0430\u0431\u043e\u0440 \u0444\u0430\u0439\u043b\u043e\u0432 \u043d\u0435\u043f\u043e\u043b\u043d\u044b\u0439. \u041f\u0440\u043e\u0432\u0435\u0440\u044c\u0442\u0435, \u0447\u0442\u043e \u043f\u043e \u0441\u0441\u044b\u043b\u043a\u0435 \u043b\u0435\u0436\u0438\u0442 \u043f\u0430\u043f\u043a\u0430 db \u00ab\u0410\u043d\u043e\u043c\u0430\u043b\u0438\u0438\u00bb 1.5.3 \u0446\u0435\u043b\u0438\u043a\u043e\u043c.\n\n"

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v1, v0}, Lru/stalker/anomaly/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v1

    :catch_0
    move-exception v3

    const/4 v4, 0x4

    if-ge v2, v4, :cond_6

    add-int/lit8 v4, v2, 0x1

    .line 160
    invoke-direct {p0, v2, v3}, Lru/stalker/anomaly/GameDownload;->retryPause(ILjava/io/IOException;)V

    move v2, v4

    goto/16 :goto_1

    .line 159
    :cond_6
    throw v3

    :catch_1
    move-exception v0

    goto :goto_3

    :catch_2
    move-exception v0

    .line 156
    :goto_3
    throw v0
.end method
