.class public Lru/stalker/ns/DownloadService;
.super Landroid/app/Service;
.source "DownloadService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/ns/DownloadService$State;
    }
.end annotation


# static fields
.field static final ACTION_START:Ljava/lang/String; = "ru.stalker.ns.download.START"

.field static final ACTION_STOP:Ljava/lang/String; = "ru.stalker.ns.download.STOP"

.field private static final CHANNEL:Ljava/lang/String; = "download"

.field static final EXTRA_DIR:Ljava/lang/String; = "dir"

.field static final EXTRA_GITHUB:Ljava/lang/String; = "github"

.field static final EXTRA_LINK:Ljava/lang/String; = "link"

.field static final EXTRA_MOD:Ljava/lang/String; = "mod"

.field static final EXTRA_PARTS:Ljava/lang/String; = "parts"

.field static final EXTRA_TORRENT:Ljava/lang/String; = "torrent"

.field static final EXTRA_VERIFY:Ljava/lang/String; = "verify"

.field private static final NOTIFY_ID:I = 0x7

.field static final state:Lru/stalker/ns/DownloadService$State;


# instance fields
.field private volatile download:Lru/stalker/ns/GameDownload;

.field private final main:Landroid/os/Handler;

.field private volatile modDownload:Lru/stalker/ns/ModDownload;

.field private volatile nsGithub:Lru/stalker/hub/NsGithub;

.field private final stop:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final tick:Ljava/lang/Runnable;

.field private title:Ljava/lang/String;

.field private volatile torrentDownload:Lru/stalker/hub/TorrentDownload;

.field private wakeLock:Landroid/os/PowerManager$WakeLock;

.field private worker:Ljava/lang/Thread;


# direct methods
.method static bridge synthetic -$$Nest$fgetmain(Lru/stalker/ns/DownloadService;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lru/stalker/ns/DownloadService;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mnotifyProgress(Lru/stalker/ns/DownloadService;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/ns/DownloadService;->notifyProgress()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 54
    new-instance v0, Lru/stalker/ns/DownloadService$State;

    invoke-direct {v0}, Lru/stalker/ns/DownloadService$State;-><init>()V

    sput-object v0, Lru/stalker/ns/DownloadService;->state:Lru/stalker/ns/DownloadService$State;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 26
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 56
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lru/stalker/ns/DownloadService;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 57
    const-string v0, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u0438\u0433\u0440\u044b"

    iput-object v0, p0, Lru/stalker/ns/DownloadService;->title:Ljava/lang/String;

    .line 64
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lru/stalker/ns/DownloadService;->main:Landroid/os/Handler;

    .line 65
    new-instance v0, Lru/stalker/ns/DownloadService$1;

    invoke-direct {v0, p0}, Lru/stalker/ns/DownloadService$1;-><init>(Lru/stalker/ns/DownloadService;)V

    iput-object v0, p0, Lru/stalker/ns/DownloadService;->tick:Ljava/lang/Runnable;

    return-void
.end method

.method private build(Ljava/lang/String;Ljava/lang/String;IIZ)Landroid/app/Notification;
    .locals 5

    .line 332
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lru/stalker/ns/LauncherActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "hub"

    const/4 v2, 0x1

    invoke-virtual {v0, v1, v2}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object v0

    const-string v1, "page"

    const-string v3, "download"

    invoke-virtual {v0, v1, v3}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Ljava/lang/String;)Landroid/content/Intent;

    move-result-object v0

    const/high16 v1, 0x20000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    const/high16 v1, 0xc000000

    const/4 v4, 0x0

    .line 333
    invoke-static {p0, v4, v0, v1}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 334
    new-instance v1, Landroid/app/Notification$Builder;

    invoke-direct {v1, p0, v3}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 335
    invoke-virtual {v1, p1}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 336
    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p1

    new-instance v3, Landroid/app/Notification$BigTextStyle;

    invoke-direct {v3}, Landroid/app/Notification$BigTextStyle;-><init>()V

    .line 337
    invoke-virtual {v3, p2}, Landroid/app/Notification$BigTextStyle;->bigText(Ljava/lang/CharSequence;)Landroid/app/Notification$BigTextStyle;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    move-result-object p1

    if-eqz p5, :cond_0

    const p2, 0x1080081

    goto :goto_0

    :cond_0
    const p2, 0x1080082

    .line 338
    :goto_0
    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 339
    invoke-virtual {p1, v0}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 340
    invoke-virtual {p1, p5}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 341
    invoke-virtual {p1, v2}, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;

    move-result-object p1

    xor-int/lit8 p2, p5, 0x1

    .line 342
    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    if-eqz p5, :cond_1

    if-lez p3, :cond_1

    .line 343
    invoke-virtual {v1, p3, p4, v4}, Landroid/app/Notification$Builder;->setProgress(IIZ)Landroid/app/Notification$Builder;

    goto :goto_1

    :cond_1
    if-eqz p5, :cond_2

    .line 344
    invoke-virtual {v1, v4, v4, v2}, Landroid/app/Notification$Builder;->setProgress(IIZ)Landroid/app/Notification$Builder;

    :cond_2
    :goto_1
    if-eqz p5, :cond_3

    .line 346
    new-instance p1, Landroid/content/Intent;

    const-class p2, Lru/stalker/ns/DownloadService;

    invoke-direct {p1, p0, p2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string p2, "ru.stalker.ns.download.STOP"

    invoke-virtual {p1, p2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const/high16 p2, 0x4000000

    .line 347
    invoke-static {p0, v2, p1, p2}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p1

    .line 348
    new-instance p2, Landroid/app/Notification$Action$Builder;

    const/4 p3, 0x0

    const-string p4, "\u041e\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c"

    invoke-direct {p2, p3, p4, p1}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    invoke-virtual {p2}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    .line 350
    :cond_3
    invoke-virtual {v1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p1

    return-object p1
.end method

.method private createChannel()V
    .locals 5

    .line 325
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Lru/stalker/ns/DownloadService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 326
    new-instance v1, Landroid/app/NotificationChannel;

    const-string v2, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u0438\u0433\u0440\u044b"

    const/4 v3, 0x2

    const-string v4, "download"

    invoke-direct {v1, v4, v2, v3}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    const/4 v2, 0x0

    .line 327
    invoke-virtual {v1, v2}, Landroid/app/NotificationChannel;->setShowBadge(Z)V

    .line 328
    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    return-void
.end method

.method static describe(Lru/stalker/ns/DownloadService$State;)Ljava/lang/String;
    .locals 11

    .line 279
    iget-boolean v0, p0, Lru/stalker/ns/DownloadService$State;->torrent:Z

    if-eqz v0, :cond_0

    invoke-static {p0}, Lru/stalker/ns/DownloadService;->describeTorrent(Lru/stalker/ns/DownloadService$State;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 281
    :cond_0
    iget-wide v0, p0, Lru/stalker/ns/DownloadService$State;->done:J

    iget-wide v2, p0, Lru/stalker/ns/DownloadService$State;->total:J

    iget-wide v4, p0, Lru/stalker/ns/DownloadService$State;->speed:J

    .line 282
    iget-object p0, p0, Lru/stalker/ns/DownloadService$State;->file:Ljava/lang/String;

    .line 283
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 284
    const-string v7, "  \u00b7  "

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_1

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 285
    :cond_1
    invoke-static {v0, v1}, Lru/stalker/ns/DownloadService;->gb(J)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide/16 v8, 0x0

    cmp-long p0, v2, v8

    if-lez p0, :cond_2

    .line 286
    const-string p0, " \u0438\u0437 "

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2, v3}, Lru/stalker/ns/DownloadService;->gb(J)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 287
    :cond_2
    const-string p0, " \u0413\u0411"

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    cmp-long p0, v4, v8

    if-lez p0, :cond_5

    .line 289
    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object p0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    long-to-double v7, v4

    const-wide v9, 0x412e848000000000L    # 1000000.0

    div-double/2addr v7, v9

    invoke-static {v7, v8}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v7

    filled-new-array {v7}, [Ljava/lang/Object;

    move-result-object v7

    const-string v8, "%.1f"

    invoke-static {p0, v8, v7}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const/16 v7, 0x2e

    const/16 v8, 0x2c

    invoke-virtual {p0, v7, v8}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p0, " \u041c\u0411/\u0441"

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    cmp-long p0, v2, v0

    if-lez p0, :cond_5

    sub-long/2addr v2, v0

    .line 291
    div-long/2addr v2, v4

    .line 292
    const-string p0, "  \u00b7  \u043e\u0441\u0442\u0430\u043b\u043e\u0441\u044c "

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide/16 v0, 0xe10

    cmp-long p0, v2, v0

    const-string v4, " \u043c\u0438\u043d"

    const-wide/16 v7, 0x3c

    if-ltz p0, :cond_3

    div-long v9, v2, v0

    rem-long/2addr v2, v0

    div-long/2addr v2, v7

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v9, v10}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, " \u0447 "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    goto :goto_1

    :cond_3
    cmp-long p0, v2, v7

    if-ltz p0, :cond_4

    .line 293
    div-long/2addr v2, v7

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_4
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, " \u0441"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_0
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 292
    :goto_1
    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 296
    :cond_5
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static describeTorrent(Lru/stalker/ns/DownloadService$State;)Ljava/lang/String;
    .locals 19

    move-object/from16 v0, p0

    .line 301
    iget-wide v1, v0, Lru/stalker/ns/DownloadService$State;->done:J

    iget-wide v3, v0, Lru/stalker/ns/DownloadService$State;->total:J

    iget-wide v5, v0, Lru/stalker/ns/DownloadService$State;->speed:J

    iget-wide v7, v0, Lru/stalker/ns/DownloadService$State;->upSpeed:J

    .line 302
    iget v9, v0, Lru/stalker/ns/DownloadService$State;->peers:I

    iget v0, v0, Lru/stalker/ns/DownloadService$State;->web:I

    .line 303
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    .line 304
    invoke-static {v1, v2}, Lru/stalker/ns/DownloadService;->gb(J)Ljava/lang/String;

    move-result-object v11

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide/16 v11, 0x0

    cmp-long v13, v3, v11

    if-lez v13, :cond_0

    .line 305
    const-string v13, " \u0438\u0437 "

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v3, v4}, Lru/stalker/ns/DownloadService;->gb(J)Ljava/lang/String;

    move-result-object v13

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v13, " \u0413\u0411 ("

    invoke-virtual {v10, v13}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide/16 v13, 0x64

    mul-long v15, v1, v13

    move-wide/from16 v17, v11

    div-long v11, v15, v3

    invoke-static {v13, v14, v11, v12}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v11

    invoke-virtual {v10, v11, v12}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v11, "%)"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_0
    move-wide/from16 v17, v11

    .line 306
    const-string v11, " \u0413\u0411"

    invoke-virtual {v10, v11}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_0
    cmp-long v11, v5, v17

    if-lez v11, :cond_1

    .line 307
    const-string v12, "  \u00b7  "

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v12, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    long-to-double v13, v5

    const-wide v15, 0x412e848000000000L    # 1000000.0

    div-double/2addr v13, v15

    invoke-static {v13, v14}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v13

    filled-new-array {v13}, [Ljava/lang/Object;

    move-result-object v13

    const-string v14, "%.1f"

    invoke-static {v12, v14, v13}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v12

    const/16 v13, 0x2e

    const/16 v14, 0x2c

    invoke-virtual {v12, v13, v14}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v12

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v12, " \u041c\u0411/\u0441"

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 308
    :cond_1
    const-string v12, "  \u00b7  \u0438\u0441\u0442\u043e\u0447\u043d\u0438\u043a\u043e\u0432 "

    invoke-virtual {v10, v12}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    if-lez v0, :cond_2

    .line 309
    const-string v9, ", \u0441\u0435\u0440\u0432\u0435\u0440\u043e\u0432 "

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    :cond_2
    if-lez v11, :cond_5

    cmp-long v0, v3, v1

    if-lez v0, :cond_5

    sub-long/2addr v3, v1

    .line 311
    div-long/2addr v3, v5

    .line 312
    const-string v0, "  \u00b7  \u043e\u0441\u0442\u0430\u043b\u043e\u0441\u044c "

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide/16 v0, 0xe10

    cmp-long v2, v3, v0

    const-string v5, " \u043c\u0438\u043d"

    const-wide/16 v11, 0x3c

    if-ltz v2, :cond_3

    div-long v13, v3, v0

    rem-long/2addr v3, v0

    div-long/2addr v3, v11

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v13, v14}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " \u0447 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_3
    cmp-long v0, v3, v11

    if-ltz v0, :cond_4

    .line 313
    div-long/2addr v3, v11

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_4
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v3, v4}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " \u0441"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 312
    :goto_2
    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_5
    cmp-long v0, v7, v17

    if-lez v0, :cond_6

    .line 315
    const-string v0, "  \u00b7  \u043e\u0442\u0434\u0430\u0447\u0430 "

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide/16 v0, 0x400

    div-long/2addr v7, v0

    invoke-virtual {v10, v7, v8}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, " \u041a\u0411/\u0441"

    invoke-virtual {v10, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 316
    :cond_6
    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method

.method private finish(Ljava/lang/String;)V
    .locals 7

    .line 239
    iget-object v0, p0, Lru/stalker/ns/DownloadService;->main:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/ns/DownloadService;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 240
    iget-object v0, p0, Lru/stalker/ns/DownloadService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/ns/DownloadService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V

    :cond_0
    const/4 v0, 0x1

    .line 241
    invoke-virtual {p0, v0}, Lru/stalker/ns/DownloadService;->stopForeground(I)V

    if-eqz p1, :cond_1

    .line 244
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Lru/stalker/ns/DownloadService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 245
    const-string v2, "S.T.A.L.K.E.R."

    const/4 v4, 0x0

    move-object v1, p0

    move-object v3, p1

    invoke-direct/range {v1 .. v6}, Lru/stalker/ns/DownloadService;->build(Ljava/lang/String;Ljava/lang/String;IIZ)Landroid/app/Notification;

    move-result-object p1

    const/16 v2, 0x8

    invoke-virtual {v0, v2, p1}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    goto :goto_0

    :cond_1
    move-object v1, p0

    :goto_0
    const/4 p1, 0x0

    .line 247
    iput-object p1, v1, Lru/stalker/ns/DownloadService;->worker:Ljava/lang/Thread;

    .line 248
    invoke-virtual {p0}, Lru/stalker/ns/DownloadService;->stopSelf()V

    return-void
.end method

.method private static gb(J)Ljava/lang/String;
    .locals 3

    .line 320
    sget-object v0, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    long-to-double p0, p0

    const-wide v1, 0x41cdcd6500000000L    # 1.0E9

    div-double/2addr p0, v1

    invoke-static {p0, p1}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object p0

    filled-new-array {p0}, [Ljava/lang/Object;

    move-result-object p0

    const-string p1, "%.1f"

    invoke-static {v0, p1, p0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    const/16 p1, 0x2e

    const/16 v0, 0x2c

    invoke-virtual {p0, p1, v0}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private notifyProgress()V
    .locals 8

    .line 265
    sget-object v0, Lru/stalker/ns/DownloadService;->state:Lru/stalker/ns/DownloadService$State;

    iget-object v1, v0, Lru/stalker/ns/DownloadService$State;->status:Ljava/lang/String;

    .line 267
    iget-wide v2, v0, Lru/stalker/ns/DownloadService$State;->done:J

    iget-wide v4, v0, Lru/stalker/ns/DownloadService$State;->total:J

    const-wide/16 v6, 0x0

    cmp-long v6, v4, v6

    if-lez v6, :cond_0

    const-wide/16 v6, 0x3e8

    mul-long/2addr v2, v6

    .line 270
    div-long/2addr v2, v4

    invoke-static {v6, v7, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    long-to-int v1, v1

    .line 271
    invoke-static {v0}, Lru/stalker/ns/DownloadService;->describe(Lru/stalker/ns/DownloadService$State;)Ljava/lang/String;

    move-result-object v0

    const/16 v2, 0x3e8

    move-object v4, v0

    move v6, v1

    move v5, v2

    goto :goto_0

    :cond_0
    const/4 v0, 0x0

    move v5, v0

    move v6, v5

    move-object v4, v1

    .line 273
    :goto_0
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Lru/stalker/ns/DownloadService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 274
    iget-object v3, p0, Lru/stalker/ns/DownloadService;->title:Ljava/lang/String;

    const/4 v7, 0x1

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Lru/stalker/ns/DownloadService;->build(Ljava/lang/String;Ljava/lang/String;IIZ)Landroid/app/Notification;

    move-result-object v1

    const/4 v2, 0x7

    invoke-virtual {v0, v2, v1}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    return-void
.end method


# virtual methods
.method synthetic lambda$onStartCommand$0$ru-stalker-ns-DownloadService(Ljava/lang/String;)V
    .locals 0

    .line 232
    invoke-direct {p0, p1}, Lru/stalker/ns/DownloadService;->finish(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onStartCommand$1$ru-stalker-ns-DownloadService(Ljava/lang/String;Ljava/io/File;Ljava/lang/String;ZZLandroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)V
    .locals 19

    .line 0
    move-object/from16 v1, p0

    move-object/from16 v0, p1

    move-object/from16 v2, p3

    const-string v8, "\u0420\u0430\u0437\u0434\u0430\u0447\u0430 \u0437\u0430\u0433\u0440\u0443\u0436\u0435\u043d\u0430: "

    .line 134
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v3

    const/4 v5, 0x2

    new-array v5, v5, [J

    const/4 v9, 0x0

    aput-wide v3, v5, v9

    const/4 v10, 0x1

    const-wide/16 v11, 0x0

    aput-wide v11, v5, v10

    .line 135
    new-instance v3, Lru/stalker/ns/DownloadService$2;

    invoke-direct {v3, v1, v5}, Lru/stalker/ns/DownloadService$2;-><init>(Lru/stalker/ns/DownloadService;[J)V

    const/4 v13, 0x0

    if-eqz v0, :cond_5

    .line 155
    :try_start_0
    invoke-static/range {p2 .. p2}, Lru/stalker/ns/ModDownload;->fetch(Ljava/io/File;)Ljava/util/List;

    move-result-object v4

    invoke-interface {v4}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v4

    move-object v5, v13

    :cond_0
    :goto_0
    invoke-interface {v4}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v4}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lru/stalker/ns/ModDownload$Mod;

    iget-object v7, v6, Lru/stalker/ns/ModDownload$Mod;->id:Ljava/lang/String;

    invoke-virtual {v7, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_0

    move-object v5, v6

    goto :goto_0

    :cond_1
    if-eqz v5, :cond_4

    .line 157
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    if-eqz v2, :cond_3

    .line 158
    const-string v4, ","

    invoke-virtual {v2, v4}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v2

    array-length v4, v2

    move v6, v9

    :goto_1
    if-ge v6, v4, :cond_3

    aget-object v7, v2, v6

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_2

    invoke-interface {v0, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v6, v6, 0x1

    goto :goto_1

    .line 159
    :cond_3
    new-instance v2, Lru/stalker/ns/ModDownload;

    iget-object v4, v1, Lru/stalker/ns/DownloadService;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    move-object/from16 p4, p2

    move-object/from16 p6, v0

    move-object/from16 p3, v2

    move-object/from16 p7, v3

    move-object/from16 p8, v4

    move-object/from16 p5, v5

    invoke-direct/range {p3 .. p8}, Lru/stalker/ns/ModDownload;-><init>(Ljava/io/File;Lru/stalker/ns/ModDownload$Mod;Ljava/util/Set;Lru/stalker/ns/GameDownload$Listener;Ljava/util/concurrent/atomic/AtomicBoolean;)V

    move-object/from16 v0, p3

    move-object/from16 v5, p5

    iput-object v0, v1, Lru/stalker/ns/DownloadService;->modDownload:Lru/stalker/ns/ModDownload;

    .line 160
    iget-object v0, v1, Lru/stalker/ns/DownloadService;->modDownload:Lru/stalker/ns/ModDownload;

    invoke-virtual {v0}, Lru/stalker/ns/ModDownload;->run()V

    .line 161
    sget-object v0, Lru/stalker/ns/DownloadService;->state:Lru/stalker/ns/DownloadService$State;

    iput-boolean v10, v0, Lru/stalker/ns/DownloadService$State;->finished:Z

    .line 162
    iget-object v2, v5, Lru/stalker/ns/ModDownload$Mod;->title:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u041c\u043e\u0434 \u00ab"

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v2, "\u00bb \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    iput-object v2, v0, Lru/stalker/ns/DownloadService$State;->status:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 164
    :try_start_1
    new-instance v0, Ljava/io/File;

    invoke-static/range {p2 .. p2}, Lru/stalker/ns/GameFiles;->appdata(Ljava/io/File;)Ljava/io/File;

    move-result-object v2

    const-string v3, "shop"

    invoke-direct {v0, v2, v3}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iget-object v2, v5, Lru/stalker/ns/ModDownload$Mod;->id:Ljava/lang/String;

    iget-object v3, v5, Lru/stalker/ns/ModDownload$Mod;->version:Ljava/lang/String;

    invoke-static {v1, v0, v2, v3}, Lru/stalker/ns/ModApi;->installed(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Lru/stalker/ns/ModApi$Stat;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    .line 156
    :cond_4
    :try_start_2
    new-instance v0, Lru/stalker/ns/GameDownload$Fatal;

    const-string v2, "\u041c\u043e\u0434\u0430 \u0431\u043e\u043b\u044c\u0448\u0435 \u043d\u0435\u0442 \u043d\u0430 \u0441\u0435\u0440\u0432\u0435\u0440\u0435."

    invoke-direct {v0, v2}, Lru/stalker/ns/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v0
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    move-exception v0

    move-object v2, v13

    goto/16 :goto_9

    :catch_0
    move-exception v0

    move-object v2, v13

    goto/16 :goto_5

    :cond_5
    move-object/from16 v17, v3

    .line 168
    const-string v14, "game_dir"

    if-eqz p4, :cond_6

    .line 169
    :try_start_3
    new-instance v0, Lru/stalker/ns/DownloadService$3;

    invoke-direct {v0, v1}, Lru/stalker/ns/DownloadService$3;-><init>(Lru/stalker/ns/DownloadService;)V

    .line 178
    new-instance v2, Lru/stalker/hub/NsGithub;

    iget-object v3, v1, Lru/stalker/ns/DownloadService;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    move-object/from16 v4, p2

    move/from16 v5, p5

    invoke-direct {v2, v4, v5, v0, v3}, Lru/stalker/hub/NsGithub;-><init>(Ljava/io/File;ZLru/stalker/hub/NsGithub$Listener;Ljava/util/concurrent/atomic/AtomicBoolean;)V

    iput-object v2, v1, Lru/stalker/ns/DownloadService;->nsGithub:Lru/stalker/hub/NsGithub;

    .line 179
    iget-object v0, v1, Lru/stalker/ns/DownloadService;->nsGithub:Lru/stalker/hub/NsGithub;

    invoke-virtual {v0}, Lru/stalker/hub/NsGithub;->run()V

    .line 180
    invoke-interface/range {p6 .. p6}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-virtual {v4}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v14, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 181
    sget-object v0, Lru/stalker/ns/DownloadService;->state:Lru/stalker/ns/DownloadService$State;

    iput-boolean v10, v0, Lru/stalker/ns/DownloadService$State;->finished:Z

    .line 182
    const-string v2, "\u00ab\u041d\u0430\u0440\u043e\u0434\u043d\u0430\u044f \u0441\u043e\u043b\u044f\u043d\u043a\u0430\u00bb \u0441\u043a\u0430\u0447\u0430\u043d\u0430, \u0441\u0432\u0435\u0440\u0435\u043d\u0430 \u0438 \u0441\u043e\u0431\u0440\u0430\u043d\u0430 \u2014 \u043c\u043e\u0436\u043d\u043e \u0438\u0433\u0440\u0430\u0442\u044c"

    iput-object v2, v0, Lru/stalker/ns/DownloadService$State;->status:Ljava/lang/String;

    :catch_1
    :goto_2
    move-object v2, v13

    goto/16 :goto_4

    :cond_6
    move-object/from16 v4, p2

    move/from16 v5, p5

    if-eqz p7, :cond_9

    .line 184
    new-instance v6, Lru/stalker/ns/DownloadService$4;

    invoke-direct {v6, v1}, Lru/stalker/ns/DownloadService$4;-><init>(Lru/stalker/ns/DownloadService;)V

    .line 197
    new-instance v0, Lru/stalker/hub/TorrentDownload;

    new-instance v2, Ljava/io/File;

    const-string v3, "files_ns"

    invoke-virtual {v1, v3, v9}, Lru/stalker/ns/DownloadService;->getDir(Ljava/lang/String;I)Ljava/io/File;

    move-result-object v3

    const-string v7, "torrent"

    invoke-direct {v2, v3, v7}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iget-object v7, v1, Lru/stalker/ns/DownloadService;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    move-object v3, v4

    move-object/from16 v4, p7

    invoke-direct/range {v0 .. v7}, Lru/stalker/hub/TorrentDownload;-><init>(Landroid/content/Context;Ljava/io/File;Ljava/io/File;Ljava/lang/String;ZLru/stalker/hub/TorrentDownload$Listener;Ljava/util/concurrent/atomic/AtomicBoolean;)V

    iput-object v0, v1, Lru/stalker/ns/DownloadService;->torrentDownload:Lru/stalker/hub/TorrentDownload;

    .line 199
    iget-object v0, v1, Lru/stalker/ns/DownloadService;->torrentDownload:Lru/stalker/hub/TorrentDownload;

    invoke-virtual {v0}, Lru/stalker/hub/TorrentDownload;->run()V

    .line 201
    iget-object v0, v1, Lru/stalker/ns/DownloadService;->torrentDownload:Lru/stalker/hub/TorrentDownload;

    invoke-virtual {v0}, Lru/stalker/hub/TorrentDownload;->isMain()Z

    move-result v0

    if-eqz v0, :cond_7

    invoke-interface/range {p6 .. p6}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    iget-object v2, v1, Lru/stalker/ns/DownloadService;->torrentDownload:Lru/stalker/hub/TorrentDownload;

    invoke-virtual {v2}, Lru/stalker/hub/TorrentDownload;->gameDir()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    invoke-interface {v0, v14, v2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 202
    :cond_7
    sget-object v0, Lru/stalker/ns/DownloadService;->state:Lru/stalker/ns/DownloadService$State;

    iput-boolean v10, v0, Lru/stalker/ns/DownloadService$State;->finished:Z

    .line 203
    iget-object v2, v1, Lru/stalker/ns/DownloadService;->torrentDownload:Lru/stalker/hub/TorrentDownload;

    invoke-virtual {v2}, Lru/stalker/hub/TorrentDownload;->isMain()Z

    move-result v2

    if-eqz v2, :cond_8

    const-string v2, "\u00ab\u041d\u0430\u0440\u043e\u0434\u043d\u0430\u044f \u0441\u043e\u043b\u044f\u043d\u043a\u0430\u00bb \u0437\u0430\u0433\u0440\u0443\u0436\u0435\u043d\u0430 \u0438 \u0441\u0432\u0435\u0440\u0435\u043d\u0430 \u0441 \u0445\u0435\u0448\u0430\u043c\u0438 \u2014 \u043c\u043e\u0436\u043d\u043e \u0438\u0433\u0440\u0430\u0442\u044c"

    goto :goto_3

    .line 204
    :cond_8
    iget-object v2, v1, Lru/stalker/ns/DownloadService;->torrentDownload:Lru/stalker/hub/TorrentDownload;

    invoke-virtual {v2}, Lru/stalker/hub/TorrentDownload;->gameDir()Ljava/io/File;

    move-result-object v2

    invoke-virtual {v2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v2

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v8}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_3
    iput-object v2, v0, Lru/stalker/ns/DownloadService$State;->status:Ljava/lang/String;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    goto :goto_2

    :cond_9
    move-object v2, v13

    .line 206
    :try_start_4
    new-instance v13, Lru/stalker/ns/GameDownload;

    iget-object v0, v1, Lru/stalker/ns/DownloadService;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    move-object/from16 v16, p6

    move-object/from16 v15, p8

    move-object/from16 v18, v0

    move-object v0, v14

    move-object/from16 v14, p2

    invoke-direct/range {v13 .. v18}, Lru/stalker/ns/GameDownload;-><init>(Ljava/io/File;Ljava/lang/String;Landroid/content/SharedPreferences;Lru/stalker/ns/GameDownload$Listener;Ljava/util/concurrent/atomic/AtomicBoolean;)V

    iput-object v13, v1, Lru/stalker/ns/DownloadService;->download:Lru/stalker/ns/GameDownload;

    .line 207
    iget-object v3, v1, Lru/stalker/ns/DownloadService;->download:Lru/stalker/ns/GameDownload;

    invoke-virtual {v3}, Lru/stalker/ns/GameDownload;->run()V

    .line 208
    invoke-interface/range {p6 .. p6}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v3

    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v4

    invoke-interface {v3, v0, v4}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 209
    sget-object v0, Lru/stalker/ns/DownloadService;->state:Lru/stalker/ns/DownloadService$State;

    iput-boolean v10, v0, Lru/stalker/ns/DownloadService$State;->finished:Z

    .line 210
    const-string v3, "\u0418\u0433\u0440\u0430 \u0437\u0430\u0433\u0440\u0443\u0436\u0435\u043d\u0430 \u2014 \u043c\u043e\u0436\u043d\u043e \u0438\u0433\u0440\u0430\u0442\u044c"

    iput-object v3, v0, Lru/stalker/ns/DownloadService$State;->status:Ljava/lang/String;

    .line 212
    :goto_4
    sget-object v0, Lru/stalker/ns/DownloadService;->state:Lru/stalker/ns/DownloadService$State;

    iget-object v3, v0, Lru/stalker/ns/DownloadService$State;->status:Ljava/lang/String;
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_2
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    .line 224
    iput-object v2, v1, Lru/stalker/ns/DownloadService;->download:Lru/stalker/ns/GameDownload;

    .line 225
    iput-object v2, v1, Lru/stalker/ns/DownloadService;->modDownload:Lru/stalker/ns/ModDownload;

    .line 226
    iput-object v2, v1, Lru/stalker/ns/DownloadService;->torrentDownload:Lru/stalker/hub/TorrentDownload;

    .line 227
    iput-object v2, v1, Lru/stalker/ns/DownloadService;->nsGithub:Lru/stalker/hub/NsGithub;

    .line 228
    iput-boolean v9, v0, Lru/stalker/ns/DownloadService$State;->running:Z

    .line 229
    iput-wide v11, v0, Lru/stalker/ns/DownloadService$State;->speed:J

    goto :goto_8

    :catchall_1
    move-exception v0

    goto :goto_9

    :catch_2
    move-exception v0

    .line 214
    :goto_5
    :try_start_5
    iget-object v3, v1, Lru/stalker/ns/DownloadService;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v3}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v3

    if-eqz v3, :cond_a

    .line 216
    sget-object v0, Lru/stalker/ns/DownloadService;->state:Lru/stalker/ns/DownloadService$State;

    const-string v3, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u043e\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u0430. \u00ab\u0421\u043a\u0430\u0447\u0430\u0442\u044c\u00bb \u043f\u0440\u043e\u0434\u043e\u043b\u0436\u0438\u0442 \u0441 \u0442\u043e\u0433\u043e \u0436\u0435 \u043c\u0435\u0441\u0442\u0430."

    iput-object v3, v0, Lru/stalker/ns/DownloadService$State;->status:Ljava/lang/String;

    move-object v13, v2

    goto :goto_7

    .line 219
    :cond_a
    sget-object v3, Lru/stalker/ns/DownloadService;->state:Lru/stalker/ns/DownloadService$State;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v4

    if-nez v4, :cond_b

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_6

    :cond_b
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    :goto_6
    iput-object v0, v3, Lru/stalker/ns/DownloadService$State;->error:Ljava/lang/String;

    .line 220
    const-string v0, ""

    iput-object v0, v3, Lru/stalker/ns/DownloadService$State;->status:Ljava/lang/String;

    .line 221
    iget-object v0, v3, Lru/stalker/ns/DownloadService$State;->error:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v4, "\u041e\u0448\u0438\u0431\u043a\u0430: "

    invoke-virtual {v3, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v13
    :try_end_5
    .catchall {:try_start_5 .. :try_end_5} :catchall_1

    .line 224
    :goto_7
    iput-object v2, v1, Lru/stalker/ns/DownloadService;->download:Lru/stalker/ns/GameDownload;

    .line 225
    iput-object v2, v1, Lru/stalker/ns/DownloadService;->modDownload:Lru/stalker/ns/ModDownload;

    .line 226
    iput-object v2, v1, Lru/stalker/ns/DownloadService;->torrentDownload:Lru/stalker/hub/TorrentDownload;

    .line 227
    iput-object v2, v1, Lru/stalker/ns/DownloadService;->nsGithub:Lru/stalker/hub/NsGithub;

    .line 228
    sget-object v0, Lru/stalker/ns/DownloadService;->state:Lru/stalker/ns/DownloadService$State;

    iput-boolean v9, v0, Lru/stalker/ns/DownloadService$State;->running:Z

    .line 229
    iput-wide v11, v0, Lru/stalker/ns/DownloadService$State;->speed:J

    move-object v3, v13

    .line 232
    :goto_8
    iget-object v0, v1, Lru/stalker/ns/DownloadService;->main:Landroid/os/Handler;

    new-instance v2, Lru/stalker/ns/DownloadService$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1, v3}, Lru/stalker/ns/DownloadService$$ExternalSyntheticLambda0;-><init>(Lru/stalker/ns/DownloadService;Ljava/lang/String;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 224
    :goto_9
    iput-object v2, v1, Lru/stalker/ns/DownloadService;->download:Lru/stalker/ns/GameDownload;

    .line 225
    iput-object v2, v1, Lru/stalker/ns/DownloadService;->modDownload:Lru/stalker/ns/ModDownload;

    .line 226
    iput-object v2, v1, Lru/stalker/ns/DownloadService;->torrentDownload:Lru/stalker/hub/TorrentDownload;

    .line 227
    iput-object v2, v1, Lru/stalker/ns/DownloadService;->nsGithub:Lru/stalker/hub/NsGithub;

    .line 228
    sget-object v2, Lru/stalker/ns/DownloadService;->state:Lru/stalker/ns/DownloadService$State;

    iput-boolean v9, v2, Lru/stalker/ns/DownloadService$State;->running:Z

    .line 229
    iput-wide v11, v2, Lru/stalker/ns/DownloadService$State;->speed:J

    .line 230
    throw v0
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public onDestroy()V
    .locals 2

    .line 253
    iget-object v0, p0, Lru/stalker/ns/DownloadService;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 254
    iget-object v0, p0, Lru/stalker/ns/DownloadService;->main:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/ns/DownloadService;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 255
    iget-object v0, p0, Lru/stalker/ns/DownloadService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/ns/DownloadService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V

    .line 256
    :cond_0
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 18

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    const/4 v7, 0x0

    if-nez v0, :cond_0

    move-object v2, v7

    goto :goto_0

    .line 75
    :cond_0
    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    .line 76
    :goto_0
    const-string v3, "ru.stalker.ns.download.STOP"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v10, 0x2

    const/4 v8, 0x1

    if-eqz v3, :cond_6

    .line 77
    iget-object v0, v1, Lru/stalker/ns/DownloadService;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v8}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 78
    iget-object v0, v1, Lru/stalker/ns/DownloadService;->download:Lru/stalker/ns/GameDownload;

    .line 79
    const-string v2, "download-abort"

    if-eqz v0, :cond_1

    new-instance v3, Ljava/lang/Thread;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lru/stalker/ns/DownloadService$$ExternalSyntheticLambda1;

    invoke-direct {v4, v0}, Lru/stalker/ns/DownloadService$$ExternalSyntheticLambda1;-><init>(Lru/stalker/ns/GameDownload;)V

    invoke-direct {v3, v4, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    .line 80
    :cond_1
    iget-object v0, v1, Lru/stalker/ns/DownloadService;->modDownload:Lru/stalker/ns/ModDownload;

    if-eqz v0, :cond_2

    .line 81
    new-instance v3, Ljava/lang/Thread;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lru/stalker/ns/DownloadService$$ExternalSyntheticLambda2;

    invoke-direct {v4, v0}, Lru/stalker/ns/DownloadService$$ExternalSyntheticLambda2;-><init>(Lru/stalker/ns/ModDownload;)V

    invoke-direct {v3, v4, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    .line 82
    :cond_2
    iget-object v0, v1, Lru/stalker/ns/DownloadService;->torrentDownload:Lru/stalker/hub/TorrentDownload;

    if-eqz v0, :cond_3

    .line 83
    invoke-virtual {v0}, Lru/stalker/hub/TorrentDownload;->abort()V

    .line 84
    :cond_3
    iget-object v0, v1, Lru/stalker/ns/DownloadService;->nsGithub:Lru/stalker/hub/NsGithub;

    if-eqz v0, :cond_4

    .line 85
    new-instance v3, Ljava/lang/Thread;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lru/stalker/ns/DownloadService$$ExternalSyntheticLambda3;

    invoke-direct {v4, v0}, Lru/stalker/ns/DownloadService$$ExternalSyntheticLambda3;-><init>(Lru/stalker/hub/NsGithub;)V

    invoke-direct {v3, v4, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    .line 86
    :cond_4
    iget-object v0, v1, Lru/stalker/ns/DownloadService;->worker:Ljava/lang/Thread;

    if-nez v0, :cond_5

    invoke-virtual {v1}, Lru/stalker/ns/DownloadService;->stopSelf()V

    :cond_5
    return v10

    .line 89
    :cond_6
    const-string v3, "ru.stalker.ns.download.START"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_12

    iget-object v2, v1, Lru/stalker/ns/DownloadService;->worker:Ljava/lang/Thread;

    if-eqz v2, :cond_7

    goto/16 :goto_7

    .line 90
    :cond_7
    const-string v2, "link"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v9

    .line 91
    new-instance v11, Ljava/io/File;

    const-string v2, "dir"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v11, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 92
    const-string v2, "mod"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 93
    const-string v2, "parts"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    if-nez v12, :cond_8

    .line 94
    const-string v2, "torrent"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    move-object v14, v2

    goto :goto_1

    :cond_8
    move-object v14, v7

    .line 95
    :goto_1
    const-string v2, "verify"

    const/4 v15, 0x0

    invoke-virtual {v0, v2, v15}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v16

    if-nez v12, :cond_9

    if-nez v14, :cond_9

    .line 96
    const-string v2, "github"

    invoke-virtual {v0, v2, v15}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v0

    if-eqz v0, :cond_9

    move v5, v8

    goto :goto_2

    :cond_9
    move v5, v15

    :goto_2
    if-eqz v12, :cond_a

    .line 97
    const-string v0, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u043c\u043e\u0434\u0430"

    goto :goto_3

    :cond_a
    const-string v0, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u0438\u0433\u0440\u044b"

    :goto_3
    iput-object v0, v1, Lru/stalker/ns/DownloadService;->title:Ljava/lang/String;

    if-nez v14, :cond_b

    if-eqz v5, :cond_c

    .line 98
    :cond_b
    const-string v0, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u00ab\u041d\u0430\u0440\u043e\u0434\u043d\u043e\u0439 \u0441\u043e\u043b\u044f\u043d\u043a\u0438\u00bb"

    iput-object v0, v1, Lru/stalker/ns/DownloadService;->title:Ljava/lang/String;

    .line 100
    :cond_c
    invoke-direct {v1}, Lru/stalker/ns/DownloadService;->createChannel()V

    .line 101
    iget-object v2, v1, Lru/stalker/ns/DownloadService;->title:Ljava/lang/String;

    move v3, v5

    const/4 v5, 0x0

    const/4 v6, 0x1

    move v4, v3

    const-string v3, "\u041f\u043e\u0434\u0433\u043e\u0442\u043e\u0432\u043a\u0430\u2026"

    move/from16 v17, v4

    const/4 v4, 0x0

    move/from16 p2, v10

    move/from16 v10, v17

    invoke-direct/range {v1 .. v6}, Lru/stalker/ns/DownloadService;->build(Ljava/lang/String;Ljava/lang/String;IIZ)Landroid/app/Notification;

    move-result-object v0

    .line 106
    :try_start_0
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1d

    const/4 v4, 0x7

    if-lt v2, v3, :cond_d

    invoke-virtual {v1, v4, v0, v8}, Lru/stalker/ns/DownloadService;->startForeground(ILandroid/app/Notification;I)V

    goto :goto_4

    .line 107
    :cond_d
    invoke-virtual {v1, v4, v0}, Lru/stalker/ns/DownloadService;->startForeground(ILandroid/app/Notification;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_4

    :catch_0
    move-exception v0

    .line 109
    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v2, Ljava/lang/StringBuilder;

    const-string v3, "download without foreground service: "

    invoke-direct {v2, v3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    const-string v2, "stalker"

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 112
    :goto_4
    const-string v0, "power"

    invoke-virtual {v1, v0}, Lru/stalker/ns/DownloadService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    .line 113
    const-string v2, "stalker:download"

    invoke-virtual {v0, v8, v2}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v0

    iput-object v0, v1, Lru/stalker/ns/DownloadService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    const-wide/32 v2, 0x1b77400

    .line 114
    invoke-virtual {v0, v2, v3}, Landroid/os/PowerManager$WakeLock;->acquire(J)V

    .line 116
    iget-object v0, v1, Lru/stalker/ns/DownloadService;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v15}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 117
    sget-object v0, Lru/stalker/ns/DownloadService;->state:Lru/stalker/ns/DownloadService$State;

    iput-boolean v8, v0, Lru/stalker/ns/DownloadService$State;->running:Z

    .line 118
    iput-boolean v15, v0, Lru/stalker/ns/DownloadService$State;->finished:Z

    .line 119
    iput-object v7, v0, Lru/stalker/ns/DownloadService$State;->error:Ljava/lang/String;

    if-eqz v12, :cond_e

    .line 120
    const-string v2, "\u041f\u043e\u043b\u0443\u0447\u0430\u044e \u0441\u043f\u0438\u0441\u043e\u043a \u0444\u0430\u0439\u043b\u043e\u0432 \u043c\u043e\u0434\u0430\u2026"

    goto :goto_5

    :cond_e
    const-string v2, "\u041f\u0440\u043e\u0432\u0435\u0440\u044f\u044e \u0441\u0441\u044b\u043b\u043a\u0443\u2026"

    :goto_5
    iput-object v2, v0, Lru/stalker/ns/DownloadService$State;->status:Ljava/lang/String;

    .line 121
    iput-object v12, v0, Lru/stalker/ns/DownloadService$State;->mod:Ljava/lang/String;

    if-eqz v14, :cond_f

    goto :goto_6

    :cond_f
    move v8, v15

    .line 122
    :goto_6
    iput-boolean v8, v0, Lru/stalker/ns/DownloadService$State;->torrent:Z

    .line 123
    iput v15, v0, Lru/stalker/ns/DownloadService$State;->web:I

    iput v15, v0, Lru/stalker/ns/DownloadService$State;->seeds:I

    iput v15, v0, Lru/stalker/ns/DownloadService$State;->peers:I

    const-wide/16 v2, 0x0

    .line 124
    iput-wide v2, v0, Lru/stalker/ns/DownloadService$State;->upSpeed:J

    if-eqz v14, :cond_10

    .line 125
    const-string v4, "\u0413\u043e\u0442\u043e\u0432\u043b\u044e \u0442\u043e\u0440\u0440\u0435\u043d\u0442\u2026"

    iput-object v4, v0, Lru/stalker/ns/DownloadService$State;->status:Ljava/lang/String;

    .line 126
    :cond_10
    iput-boolean v10, v0, Lru/stalker/ns/DownloadService$State;->github:Z

    if-eqz v10, :cond_11

    .line 127
    const-string v4, "\u041f\u043e\u0434\u043a\u043b\u044e\u0447\u0430\u044e\u0441\u044c \u043a GitHub \u0430\u0432\u0442\u043e\u0440\u0430 \u0441\u0431\u043e\u0440\u043a\u0438\u2026"

    iput-object v4, v0, Lru/stalker/ns/DownloadService$State;->status:Ljava/lang/String;

    .line 128
    :cond_11
    iput-wide v2, v0, Lru/stalker/ns/DownloadService$State;->speed:J

    iput-wide v2, v0, Lru/stalker/ns/DownloadService$State;->total:J

    iput-wide v2, v0, Lru/stalker/ns/DownloadService$State;->done:J

    .line 129
    const-string v2, ""

    iput-object v2, v0, Lru/stalker/ns/DownloadService$State;->file:Ljava/lang/String;

    .line 130
    const-string v0, "launcher_ns"

    const/4 v2, 0x4

    invoke-virtual {v1, v0, v2}, Lru/stalker/ns/DownloadService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v7

    .line 131
    iget-object v0, v1, Lru/stalker/ns/DownloadService;->main:Landroid/os/Handler;

    iget-object v2, v1, Lru/stalker/ns/DownloadService;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 133
    new-instance v15, Ljava/lang/Thread;

    new-instance v0, Lru/stalker/ns/DownloadService$$ExternalSyntheticLambda4;

    move v5, v10

    move-object v3, v11

    move-object v2, v12

    move-object v4, v13

    move-object v8, v14

    move/from16 v6, v16

    invoke-direct/range {v0 .. v9}, Lru/stalker/ns/DownloadService$$ExternalSyntheticLambda4;-><init>(Lru/stalker/ns/DownloadService;Ljava/lang/String;Ljava/io/File;Ljava/lang/String;ZZLandroid/content/SharedPreferences;Ljava/lang/String;Ljava/lang/String;)V

    const-string v2, "game-download"

    invoke-direct {v15, v0, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object v15, v1, Lru/stalker/ns/DownloadService;->worker:Ljava/lang/Thread;

    .line 234
    invoke-virtual {v15}, Ljava/lang/Thread;->start()V

    return p2

    :cond_12
    :goto_7
    move/from16 p2, v10

    return p2
.end method
