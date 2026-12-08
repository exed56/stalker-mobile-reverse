.class public Lru/stalker/anomaly/DownloadService;
.super Landroid/app/Service;
.source "DownloadService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/anomaly/DownloadService$State;
    }
.end annotation


# static fields
.field static final ACTION_START:Ljava/lang/String; = "ru.stalker.anomaly.download.START"

.field static final ACTION_STOP:Ljava/lang/String; = "ru.stalker.anomaly.download.STOP"

.field private static final CHANNEL:Ljava/lang/String; = "download"

.field static final EXTRA_DIR:Ljava/lang/String; = "dir"

.field static final EXTRA_LINK:Ljava/lang/String; = "link"

.field static final EXTRA_MOD:Ljava/lang/String; = "mod"

.field static final EXTRA_P2P:Ljava/lang/String; = "p2p"

.field static final EXTRA_PARTS:Ljava/lang/String; = "parts"

.field private static final NOTIFY_ID:I = 0x7

.field static final state:Lru/stalker/anomaly/DownloadService$State;


# instance fields
.field private volatile download:Lru/stalker/anomaly/GameDownload;

.field private final main:Landroid/os/Handler;

.field private volatile modDownload:Lru/stalker/anomaly/ModDownload;

.field private final stop:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final tick:Ljava/lang/Runnable;

.field private title:Ljava/lang/String;

.field private wakeLock:Landroid/os/PowerManager$WakeLock;

.field private worker:Ljava/lang/Thread;


# direct methods
.method static bridge synthetic -$$Nest$fgetmain(Lru/stalker/anomaly/DownloadService;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/DownloadService;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mnotifyProgress(Lru/stalker/anomaly/DownloadService;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/DownloadService;->notifyProgress()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 50
    new-instance v0, Lru/stalker/anomaly/DownloadService$State;

    invoke-direct {v0}, Lru/stalker/anomaly/DownloadService$State;-><init>()V

    sput-object v0, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 27
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 52
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/DownloadService;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 56
    const-string v0, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u0438\u0433\u0440\u044b"

    iput-object v0, p0, Lru/stalker/anomaly/DownloadService;->title:Ljava/lang/String;

    .line 58
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lru/stalker/anomaly/DownloadService;->main:Landroid/os/Handler;

    .line 59
    new-instance v0, Lru/stalker/anomaly/DownloadService$1;

    invoke-direct {v0, p0}, Lru/stalker/anomaly/DownloadService$1;-><init>(Lru/stalker/anomaly/DownloadService;)V

    iput-object v0, p0, Lru/stalker/anomaly/DownloadService;->tick:Ljava/lang/Runnable;

    return-void
.end method

.method private build(Ljava/lang/String;Ljava/lang/String;IIZ)Landroid/app/Notification;
    .locals 5

    .line 347
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lru/stalker/anomaly/LauncherActivity;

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

    .line 348
    invoke-static {p0, v4, v0, v1}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 349
    new-instance v1, Landroid/app/Notification$Builder;

    invoke-direct {v1, p0, v3}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 350
    invoke-virtual {v1, p1}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 351
    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p1

    new-instance v3, Landroid/app/Notification$BigTextStyle;

    invoke-direct {v3}, Landroid/app/Notification$BigTextStyle;-><init>()V

    .line 352
    invoke-virtual {v3, p2}, Landroid/app/Notification$BigTextStyle;->bigText(Ljava/lang/CharSequence;)Landroid/app/Notification$BigTextStyle;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    move-result-object p1

    if-eqz p5, :cond_0

    const p2, 0x1080081

    goto :goto_0

    :cond_0
    const p2, 0x1080082

    .line 353
    :goto_0
    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 354
    invoke-virtual {p1, v0}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 355
    invoke-virtual {p1, p5}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 356
    invoke-virtual {p1, v2}, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;

    move-result-object p1

    xor-int/lit8 p2, p5, 0x1

    .line 357
    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    if-eqz p5, :cond_1

    if-lez p3, :cond_1

    .line 358
    invoke-virtual {v1, p3, p4, v4}, Landroid/app/Notification$Builder;->setProgress(IIZ)Landroid/app/Notification$Builder;

    goto :goto_1

    :cond_1
    if-eqz p5, :cond_2

    .line 359
    invoke-virtual {v1, v4, v4, v2}, Landroid/app/Notification$Builder;->setProgress(IIZ)Landroid/app/Notification$Builder;

    :cond_2
    :goto_1
    if-eqz p5, :cond_3

    .line 361
    new-instance p1, Landroid/content/Intent;

    const-class p2, Lru/stalker/anomaly/DownloadService;

    invoke-direct {p1, p0, p2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string p2, "ru.stalker.anomaly.download.STOP"

    invoke-virtual {p1, p2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const/high16 p2, 0x4000000

    .line 362
    invoke-static {p0, v2, p1, p2}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p1

    .line 363
    new-instance p2, Landroid/app/Notification$Action$Builder;

    const/4 p3, 0x0

    const-string p4, "\u041e\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c"

    invoke-direct {p2, p3, p4, p1}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    invoke-virtual {p2}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    .line 365
    :cond_3
    invoke-virtual {v1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p1

    return-object p1
.end method

.method private createChannel()V
    .locals 5

    .line 340
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Lru/stalker/anomaly/DownloadService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 341
    new-instance v1, Landroid/app/NotificationChannel;

    const-string v2, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u0438\u0433\u0440\u044b"

    const/4 v3, 0x2

    const-string v4, "download"

    invoke-direct {v1, v4, v2, v3}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    const/4 v2, 0x0

    .line 342
    invoke-virtual {v1, v2}, Landroid/app/NotificationChannel;->setShowBadge(Z)V

    .line 343
    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    return-void
.end method

.method static describe(Lru/stalker/anomaly/DownloadService$State;)Ljava/lang/String;
    .locals 11

    .line 298
    iget-boolean v0, p0, Lru/stalker/anomaly/DownloadService$State;->p2p:Z

    if-eqz v0, :cond_0

    invoke-static {p0}, Lru/stalker/anomaly/DownloadService;->describeP2p(Lru/stalker/anomaly/DownloadService$State;)Ljava/lang/String;

    move-result-object p0

    return-object p0

    .line 300
    :cond_0
    iget-wide v0, p0, Lru/stalker/anomaly/DownloadService$State;->done:J

    iget-wide v2, p0, Lru/stalker/anomaly/DownloadService$State;->total:J

    iget-wide v4, p0, Lru/stalker/anomaly/DownloadService$State;->speed:J

    .line 301
    iget-object p0, p0, Lru/stalker/anomaly/DownloadService$State;->file:Ljava/lang/String;

    .line 302
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 303
    const-string v7, "  \u00b7  "

    if-eqz p0, :cond_1

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_1

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 304
    :cond_1
    invoke-static {v0, v1}, Lru/stalker/anomaly/DownloadService;->gb(J)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide/16 v8, 0x0

    cmp-long p0, v2, v8

    if-lez p0, :cond_2

    .line 305
    const-string p0, " \u0438\u0437 "

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2, v3}, Lru/stalker/anomaly/DownloadService;->gb(J)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 306
    :cond_2
    const-string p0, " \u0413\u0411"

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    cmp-long p0, v4, v8

    if-lez p0, :cond_5

    .line 308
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

    .line 310
    div-long/2addr v2, v4

    .line 311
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

    .line 312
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

    .line 311
    :goto_1
    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 315
    :cond_5
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method static describeP2p(Lru/stalker/anomaly/DownloadService$State;)Ljava/lang/String;
    .locals 12

    .line 320
    iget-wide v0, p0, Lru/stalker/anomaly/DownloadService$State;->done:J

    iget-wide v2, p0, Lru/stalker/anomaly/DownloadService$State;->total:J

    iget-wide v4, p0, Lru/stalker/anomaly/DownloadService$State;->speed:J

    .line 321
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    .line 322
    invoke-static {v0, v1}, Lru/stalker/anomaly/DownloadService;->gb(J)Ljava/lang/String;

    move-result-object v6

    invoke-virtual {p0, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide/16 v6, 0x0

    cmp-long v8, v2, v6

    if-lez v8, :cond_0

    .line 323
    const-string v8, " \u0438\u0437 "

    invoke-virtual {p0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2, v3}, Lru/stalker/anomaly/DownloadService;->gb(J)Ljava/lang/String;

    move-result-object v8

    invoke-virtual {p0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v8, " \u0413\u0411 ("

    invoke-virtual {p0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide/16 v8, 0x64

    mul-long v10, v0, v8

    div-long/2addr v10, v2

    invoke-static {v8, v9, v10, v11}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v8

    invoke-virtual {p0, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v8, "%)"

    invoke-virtual {p0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    .line 324
    :cond_0
    const-string v8, " \u0413\u0411"

    invoke-virtual {p0, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_0
    cmp-long v6, v4, v6

    if-lez v6, :cond_1

    .line 325
    const-string v7, "  \u00b7  "

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    sget-object v7, Ljava/util/Locale;->ROOT:Ljava/util/Locale;

    long-to-double v8, v4

    const-wide v10, 0x412e848000000000L    # 1000000.0

    div-double/2addr v8, v10

    invoke-static {v8, v9}, Ljava/lang/Double;->valueOf(D)Ljava/lang/Double;

    move-result-object v8

    filled-new-array {v8}, [Ljava/lang/Object;

    move-result-object v8

    const-string v9, "%.1f"

    invoke-static {v7, v9, v8}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v7

    const/16 v8, 0x2e

    const/16 v9, 0x2c

    invoke-virtual {v7, v8, v9}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, " \u041c\u0411/\u0441"

    invoke-virtual {p0, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :cond_1
    if-lez v6, :cond_4

    cmp-long v6, v2, v0

    if-lez v6, :cond_4

    sub-long/2addr v2, v0

    .line 327
    div-long/2addr v2, v4

    .line 328
    const-string v0, "  \u00b7  \u043e\u0441\u0442\u0430\u043b\u043e\u0441\u044c "

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide/16 v0, 0xe10

    cmp-long v4, v2, v0

    const-string v5, " \u043c\u0438\u043d"

    const-wide/16 v6, 0x3c

    if-ltz v4, :cond_2

    div-long v8, v2, v0

    rem-long/2addr v2, v0

    div-long/2addr v2, v6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v8, v9}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " \u0447 "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_2

    :cond_2
    cmp-long v0, v2, v6

    if-ltz v0, :cond_3

    .line 329
    div-long/2addr v2, v6

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v5}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_1

    :cond_3
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v1, " \u0441"

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_1
    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    .line 328
    :goto_2
    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 331
    :cond_4
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private finish(Ljava/lang/String;)V
    .locals 7

    .line 258
    iget-object v0, p0, Lru/stalker/anomaly/DownloadService;->main:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/anomaly/DownloadService;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 259
    iget-object v0, p0, Lru/stalker/anomaly/DownloadService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/anomaly/DownloadService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V

    :cond_0
    const/4 v0, 0x1

    .line 260
    invoke-virtual {p0, v0}, Lru/stalker/anomaly/DownloadService;->stopForeground(I)V

    if-eqz p1, :cond_1

    .line 263
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Lru/stalker/anomaly/DownloadService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 264
    const-string v2, "S.T.A.L.K.E.R."

    const/4 v4, 0x0

    move-object v1, p0

    move-object v3, p1

    invoke-direct/range {v1 .. v6}, Lru/stalker/anomaly/DownloadService;->build(Ljava/lang/String;Ljava/lang/String;IIZ)Landroid/app/Notification;

    move-result-object p1

    const/16 v2, 0x8

    invoke-virtual {v0, v2, p1}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    goto :goto_0

    :cond_1
    move-object v1, p0

    :goto_0
    const/4 p1, 0x0

    .line 266
    iput-object p1, v1, Lru/stalker/anomaly/DownloadService;->worker:Ljava/lang/Thread;

    .line 267
    invoke-virtual {p0}, Lru/stalker/anomaly/DownloadService;->stopSelf()V

    return-void
.end method

.method private static gb(J)Ljava/lang/String;
    .locals 3

    .line 335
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

    .line 284
    sget-object v0, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    iget-object v1, v0, Lru/stalker/anomaly/DownloadService$State;->status:Ljava/lang/String;

    .line 286
    iget-wide v2, v0, Lru/stalker/anomaly/DownloadService$State;->done:J

    iget-wide v4, v0, Lru/stalker/anomaly/DownloadService$State;->total:J

    const-wide/16 v6, 0x0

    cmp-long v6, v4, v6

    if-lez v6, :cond_0

    const-wide/16 v6, 0x3e8

    mul-long/2addr v2, v6

    .line 289
    div-long/2addr v2, v4

    invoke-static {v6, v7, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    long-to-int v1, v1

    .line 290
    invoke-static {v0}, Lru/stalker/anomaly/DownloadService;->describe(Lru/stalker/anomaly/DownloadService$State;)Ljava/lang/String;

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

    .line 292
    :goto_0
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Lru/stalker/anomaly/DownloadService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 293
    iget-object v3, p0, Lru/stalker/anomaly/DownloadService;->title:Ljava/lang/String;

    const/4 v7, 0x1

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Lru/stalker/anomaly/DownloadService;->build(Ljava/lang/String;Ljava/lang/String;IIZ)Landroid/app/Notification;

    move-result-object v1

    const/4 v2, 0x7

    invoke-virtual {v0, v2, v1}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    return-void
.end method

.method private startModWorker(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V
    .locals 2

    .line 200
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lru/stalker/anomaly/DownloadService$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1, p2, p3}, Lru/stalker/anomaly/DownloadService$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/DownloadService;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V

    const-string p1, "mod-download"

    invoke-direct {v0, v1, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object v0, p0, Lru/stalker/anomaly/DownloadService;->worker:Ljava/lang/Thread;

    .line 254
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    return-void
.end method


# virtual methods
.method synthetic lambda$onStartCommand$0$ru-stalker-anomaly-DownloadService(Ljava/lang/String;)V
    .locals 0

    .line 192
    invoke-direct {p0, p1}, Lru/stalker/anomaly/DownloadService;->finish(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onStartCommand$1$ru-stalker-anomaly-DownloadService(ZLjava/io/File;Ljava/lang/String;Landroid/content/SharedPreferences;)V
    .locals 21

    .line 0
    move-object/from16 v1, p0

    const-string v9, "\u041e\u0448\u0438\u0431\u043a\u0430: "

    const-string v10, "p2p unavailable: "

    const-string v0, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u0437\u0430\u043a\u043e\u043d\u0447\u0438\u043b\u0430\u0441\u044c, \u043d\u043e \u043d\u0435 \u0445\u0432\u0430\u0442\u0430\u0435\u0442 \u0430\u0440\u0445\u0438\u0432\u043e\u0432: "

    .line 123
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    const/4 v4, 0x2

    new-array v4, v4, [J

    const/4 v11, 0x0

    aput-wide v2, v4, v11

    const/4 v12, 0x1

    const-wide/16 v13, 0x0

    aput-wide v13, v4, v12

    .line 124
    new-instance v15, Lru/stalker/anomaly/DownloadService$2;

    invoke-direct {v15, v1, v4}, Lru/stalker/anomaly/DownloadService$2;-><init>(Lru/stalker/anomaly/DownloadService;[J)V

    const/4 v2, 0x0

    if-eqz p1, :cond_0

    .line 144
    :try_start_0
    new-instance v7, Lru/stalker/anomaly/DownloadService$3;

    invoke-direct {v7, v1}, Lru/stalker/anomaly/DownloadService$3;-><init>(Lru/stalker/anomaly/DownloadService;)V
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_3
    .catchall {:try_start_0 .. :try_end_0} :catchall_1

    move-object v3, v2

    .line 157
    :try_start_1
    sget-object v2, Lru/stalker/hub/P2p;->ANOMALY:Lru/stalker/hub/P2p$Share;

    new-instance v4, Ljava/io/File;

    const-string v5, "files_anomaly"

    invoke-virtual {v1, v5, v11}, Lru/stalker/anomaly/DownloadService;->getDir(Ljava/lang/String;I)Ljava/io/File;

    move-result-object v5

    const-string v6, "p2p"

    invoke-direct {v4, v5, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v5, ""

    iget-object v8, v1, Lru/stalker/anomaly/DownloadService;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;
    :try_end_1
    .catch Lru/stalker/hub/P2p$Unavailable; {:try_start_1 .. :try_end_1} :catch_2
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    const/4 v6, 0x0

    move-object v13, v3

    move-object/from16 v3, p2

    :try_start_2
    invoke-static/range {v1 .. v8}, Lru/stalker/hub/P2p;->download(Landroid/content/Context;Lru/stalker/hub/P2p$Share;Ljava/io/File;Ljava/io/File;Ljava/lang/String;ZLru/stalker/hub/TorrentDownload$Listener;Ljava/util/concurrent/atomic/AtomicBoolean;)Lorg/libtorrent4j/TorrentInfo;
    :try_end_2
    .catch Lru/stalker/hub/P2p$Unavailable; {:try_start_2 .. :try_end_2} :catch_0
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_4
    .catchall {:try_start_2 .. :try_end_2} :catchall_2

    goto :goto_1

    :catch_0
    move-exception v0

    goto :goto_0

    :catchall_0
    move-exception v0

    move-object v13, v3

    goto/16 :goto_7

    :catch_1
    move-exception v0

    move-object v13, v3

    goto/16 :goto_3

    :catch_2
    move-exception v0

    move-object v13, v3

    .line 160
    :goto_0
    :try_start_3
    const-string v2, "stalker"

    invoke-virtual {v0}, Lru/stalker/hub/P2p$Unavailable;->getCause()Ljava/lang/Throwable;

    move-result-object v0

    invoke-static {v0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v0

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-static {v2, v0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    .line 161
    new-instance v0, Lru/stalker/anomaly/GameDownload$Fatal;

    const-string v2, "\u041d\u0430 \u044d\u0442\u043e\u043c \u0442\u0435\u043b\u0435\u0444\u043e\u043d\u0435 \u043e\u0431\u043c\u0435\u043d \u043c\u0435\u0436\u0434\u0443 \u0438\u0433\u0440\u043e\u043a\u0430\u043c\u0438 \u043d\u0435 \u0437\u0430\u043f\u0443\u0441\u043a\u0430\u0435\u0442\u0441\u044f, \u0430 \u0430\u0440\u0445\u0438\u0432 \u0441 \u043d\u0430\u0448\u0435\u0433\u043e \u0441\u0435\u0440\u0432\u0435\u0440\u0430 \u0431\u043e\u043b\u044c\u0448\u0435 \u043d\u0435 \u0440\u0430\u0437\u0434\u0430\u0451\u0442\u0441\u044f. \u0412\u044b\u0431\u0435\u0440\u0438\u0442\u0435 \u00ab\u0421\u0432\u043e\u044f \u0441\u0441\u044b\u043b\u043a\u0430\u00bb \u0438 \u0432\u0441\u0442\u0430\u0432\u044c\u0442\u0435 \u0441\u0441\u044b\u043b\u043a\u0443 \u043d\u0430 \u043a\u043e\u043f\u0438\u044e \u0438\u0433\u0440\u044b."

    invoke-direct {v0, v2}, Lru/stalker/anomaly/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v0

    :catchall_1
    move-exception v0

    move-object v13, v2

    goto/16 :goto_7

    :catch_3
    move-exception v0

    move-object v13, v2

    goto :goto_3

    :cond_0
    move-object v13, v2

    :goto_1
    if-eqz p1, :cond_2

    .line 166
    invoke-static/range {p2 .. p2}, Lru/stalker/anomaly/GameFiles;->missingArchives(Ljava/io/File;)Ljava/util/List;

    move-result-object v2

    .line 167
    invoke-interface {v2}, Ljava/util/List;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1

    goto :goto_2

    :cond_1
    new-instance v3, Lru/stalker/anomaly/GameDownload$Fatal;

    invoke-static {v2}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object v2

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v4, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-direct {v3, v0}, Lru/stalker/anomaly/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw v3

    :cond_2
    move-object/from16 v19, v15

    .line 169
    new-instance v15, Lru/stalker/anomaly/GameDownload;

    iget-object v0, v1, Lru/stalker/anomaly/DownloadService;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    move-object/from16 v16, p2

    move-object/from16 v17, p3

    move-object/from16 v18, p4

    move-object/from16 v20, v0

    invoke-direct/range {v15 .. v20}, Lru/stalker/anomaly/GameDownload;-><init>(Ljava/io/File;Ljava/lang/String;Landroid/content/SharedPreferences;Lru/stalker/anomaly/GameDownload$Listener;Ljava/util/concurrent/atomic/AtomicBoolean;)V

    iput-object v15, v1, Lru/stalker/anomaly/DownloadService;->download:Lru/stalker/anomaly/GameDownload;

    .line 170
    iget-object v0, v1, Lru/stalker/anomaly/DownloadService;->download:Lru/stalker/anomaly/GameDownload;

    invoke-virtual {v0}, Lru/stalker/anomaly/GameDownload;->run()V

    .line 172
    :goto_2
    invoke-interface/range {p4 .. p4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    const-string v2, "game_dir"

    invoke-virtual/range {p2 .. p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-interface {v0, v2, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object v0

    invoke-interface {v0}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 173
    sget-object v0, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    iput-boolean v12, v0, Lru/stalker/anomaly/DownloadService$State;->finished:Z

    .line 174
    const-string v2, "\u0418\u0433\u0440\u0430 \u0437\u0430\u0433\u0440\u0443\u0436\u0435\u043d\u0430 \u2014 \u043c\u043e\u0436\u043d\u043e \u0438\u0433\u0440\u0430\u0442\u044c"

    iput-object v2, v0, Lru/stalker/anomaly/DownloadService$State;->status:Ljava/lang/String;

    .line 175
    iget-object v2, v0, Lru/stalker/anomaly/DownloadService$State;->status:Ljava/lang/String;
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_4
    .catchall {:try_start_3 .. :try_end_3} :catchall_2

    .line 187
    iput-object v13, v1, Lru/stalker/anomaly/DownloadService;->download:Lru/stalker/anomaly/GameDownload;

    goto :goto_6

    :catchall_2
    move-exception v0

    goto :goto_7

    :catch_4
    move-exception v0

    .line 177
    :goto_3
    :try_start_4
    iget-object v2, v1, Lru/stalker/anomaly/DownloadService;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v2

    if-eqz v2, :cond_3

    .line 179
    sget-object v0, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    const-string v2, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u043e\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u0430. \u00ab\u0421\u043a\u0430\u0447\u0430\u0442\u044c\u00bb \u043f\u0440\u043e\u0434\u043e\u043b\u0436\u0438\u0442 \u0441 \u0442\u043e\u0433\u043e \u0436\u0435 \u043c\u0435\u0441\u0442\u0430."

    iput-object v2, v0, Lru/stalker/anomaly/DownloadService$State;->status:Ljava/lang/String;

    move-object v2, v13

    goto :goto_5

    .line 182
    :cond_3
    sget-object v2, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v3

    if-nez v3, :cond_4

    invoke-virtual {v0}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_4

    :cond_4
    invoke-virtual {v0}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    :goto_4
    iput-object v0, v2, Lru/stalker/anomaly/DownloadService$State;->error:Ljava/lang/String;

    .line 183
    const-string v0, ""

    iput-object v0, v2, Lru/stalker/anomaly/DownloadService$State;->status:Ljava/lang/String;

    .line 184
    iget-object v0, v2, Lru/stalker/anomaly/DownloadService$State;->error:Ljava/lang/String;

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v9}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_2

    .line 187
    :goto_5
    iput-object v13, v1, Lru/stalker/anomaly/DownloadService;->download:Lru/stalker/anomaly/GameDownload;

    .line 188
    sget-object v0, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    :goto_6
    iput-boolean v11, v0, Lru/stalker/anomaly/DownloadService$State;->running:Z

    const-wide/16 v3, 0x0

    .line 189
    iput-wide v3, v0, Lru/stalker/anomaly/DownloadService$State;->speed:J

    .line 192
    iget-object v0, v1, Lru/stalker/anomaly/DownloadService;->main:Landroid/os/Handler;

    new-instance v3, Lru/stalker/anomaly/DownloadService$$ExternalSyntheticLambda1;

    invoke-direct {v3, v1, v2}, Lru/stalker/anomaly/DownloadService$$ExternalSyntheticLambda1;-><init>(Lru/stalker/anomaly/DownloadService;Ljava/lang/String;)V

    invoke-virtual {v0, v3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 187
    :goto_7
    iput-object v13, v1, Lru/stalker/anomaly/DownloadService;->download:Lru/stalker/anomaly/GameDownload;

    .line 188
    sget-object v2, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    iput-boolean v11, v2, Lru/stalker/anomaly/DownloadService$State;->running:Z

    const-wide/16 v3, 0x0

    .line 189
    iput-wide v3, v2, Lru/stalker/anomaly/DownloadService$State;->speed:J

    .line 190
    throw v0
.end method

.method synthetic lambda$startModWorker$2$ru-stalker-anomaly-DownloadService(Ljava/lang/String;)V
    .locals 0

    .line 252
    invoke-direct {p0, p1}, Lru/stalker/anomaly/DownloadService;->finish(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$startModWorker$3$ru-stalker-anomaly-DownloadService(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V
    .locals 12

    .line 201
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const/4 v2, 0x2

    new-array v2, v2, [J

    const/4 v3, 0x0

    aput-wide v0, v2, v3

    const/4 v0, 0x1

    const-wide/16 v4, 0x0

    aput-wide v4, v2, v0

    .line 202
    new-instance v10, Lru/stalker/anomaly/DownloadService$4;

    invoke-direct {v10, p0, v2}, Lru/stalker/anomaly/DownloadService$4;-><init>(Lru/stalker/anomaly/DownloadService;[J)V

    const/4 v1, 0x0

    .line 221
    :try_start_0
    invoke-static {p0, p1}, Lru/stalker/anomaly/ModDownload;->fetch(Landroid/content/Context;Ljava/io/File;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v2

    move-object v8, v1

    :cond_0
    :goto_0
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v6

    if-eqz v6, :cond_1

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v6

    check-cast v6, Lru/stalker/anomaly/ModDownload$Mod;

    iget-object v7, v6, Lru/stalker/anomaly/ModDownload$Mod;->id:Ljava/lang/String;

    invoke-virtual {v7, p2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_0

    move-object v8, v6

    goto :goto_0

    :cond_1
    if-eqz v8, :cond_4

    .line 223
    new-instance v9, Ljava/util/HashSet;

    invoke-direct {v9}, Ljava/util/HashSet;-><init>()V

    if-eqz p3, :cond_3

    .line 224
    const-string p2, ","

    invoke-virtual {p3, p2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p2

    array-length p3, p2

    move v2, v3

    :goto_1
    if-ge v2, p3, :cond_3

    aget-object v6, p2, v2

    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_2

    invoke-interface {v9, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 225
    :cond_3
    new-instance v6, Lru/stalker/anomaly/ModDownload;

    iget-object v11, p0, Lru/stalker/anomaly/DownloadService;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    move-object v7, p1

    invoke-direct/range {v6 .. v11}, Lru/stalker/anomaly/ModDownload;-><init>(Ljava/io/File;Lru/stalker/anomaly/ModDownload$Mod;Ljava/util/Set;Lru/stalker/anomaly/GameDownload$Listener;Ljava/util/concurrent/atomic/AtomicBoolean;)V

    iput-object v6, p0, Lru/stalker/anomaly/DownloadService;->modDownload:Lru/stalker/anomaly/ModDownload;

    .line 226
    iget-object p1, p0, Lru/stalker/anomaly/DownloadService;->modDownload:Lru/stalker/anomaly/ModDownload;

    invoke-virtual {p1}, Lru/stalker/anomaly/ModDownload;->run()V

    .line 228
    invoke-static {v7, v8}, Lru/stalker/anomaly/ModDownload;->modDir(Ljava/io/File;Lru/stalker/anomaly/ModDownload$Mod;)Ljava/io/File;

    move-result-object p1

    invoke-static {p0, p1}, Lru/stalker/anomaly/ModTrust;->record(Landroid/content/Context;Ljava/io/File;)V

    .line 229
    sget-object p1, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    iput-boolean v0, p1, Lru/stalker/anomaly/DownloadService$State;->finished:Z

    .line 230
    iget-object p2, v8, Lru/stalker/anomaly/ModDownload$Mod;->title:Ljava/lang/String;

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u041c\u043e\u0434 \u00ab"

    invoke-virtual {p3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\u00bb \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d"

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    iput-object p2, p1, Lru/stalker/anomaly/DownloadService$State;->status:Ljava/lang/String;

    .line 231
    iget-object p1, p1, Lru/stalker/anomaly/DownloadService$State;->status:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 233
    :try_start_1
    new-instance p2, Ljava/io/File;

    new-instance p3, Ljava/io/File;

    invoke-static {v7}, Lru/stalker/anomaly/GameFiles;->ownDir(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    const-string v2, "appdata"

    invoke-direct {p3, v0, v2}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    const-string v0, "shop"

    invoke-direct {p2, p3, v0}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iget-object p3, v8, Lru/stalker/anomaly/ModDownload$Mod;->id:Ljava/lang/String;

    iget-object v0, v8, Lru/stalker/anomaly/ModDownload$Mod;->version:Ljava/lang/String;

    invoke-static {p0, p2, p3, v0}, Lru/stalker/anomaly/ModApi;->installed(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Lru/stalker/anomaly/ModApi$Stat;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_3

    .line 222
    :cond_4
    :try_start_2
    new-instance p1, Lru/stalker/anomaly/GameDownload$Fatal;

    const-string p2, "\u041c\u043e\u0434\u0430 \u0431\u043e\u043b\u044c\u0448\u0435 \u043d\u0435\u0442 \u043d\u0430 \u0441\u0435\u0440\u0432\u0435\u0440\u0435."

    invoke-direct {p1, p2}, Lru/stalker/anomaly/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw p1
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    :catchall_0
    move-exception v0

    move-object p1, v0

    goto :goto_4

    :catch_0
    move-exception v0

    move-object p1, v0

    .line 238
    :try_start_3
    iget-object p2, p0, Lru/stalker/anomaly/DownloadService;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p2

    if-eqz p2, :cond_5

    .line 239
    sget-object p1, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    const-string p2, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u043c\u043e\u0434\u0430 \u043e\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u0430. \u00ab\u0423\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c\u00bb \u043f\u0440\u043e\u0434\u043e\u043b\u0436\u0438\u0442 \u0441 \u0442\u043e\u0433\u043e \u0436\u0435 \u043c\u0435\u0441\u0442\u0430."

    iput-object p2, p1, Lru/stalker/anomaly/DownloadService$State;->status:Ljava/lang/String;

    move-object p1, v1

    goto :goto_3

    .line 242
    :cond_5
    sget-object p2, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p3

    if-nez p3, :cond_6

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_2

    :cond_6
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    :goto_2
    iput-object p1, p2, Lru/stalker/anomaly/DownloadService$State;->error:Ljava/lang/String;

    .line 243
    const-string p1, ""

    iput-object p1, p2, Lru/stalker/anomaly/DownloadService$State;->status:Ljava/lang/String;

    .line 244
    iget-object p1, p2, Lru/stalker/anomaly/DownloadService$State;->error:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "\u041e\u0448\u0438\u0431\u043a\u0430: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    .line 247
    :catch_1
    :goto_3
    iput-object v1, p0, Lru/stalker/anomaly/DownloadService;->modDownload:Lru/stalker/anomaly/ModDownload;

    .line 248
    sget-object p2, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    iput-boolean v3, p2, Lru/stalker/anomaly/DownloadService$State;->running:Z

    .line 249
    iput-wide v4, p2, Lru/stalker/anomaly/DownloadService$State;->speed:J

    .line 252
    iget-object p2, p0, Lru/stalker/anomaly/DownloadService;->main:Landroid/os/Handler;

    new-instance p3, Lru/stalker/anomaly/DownloadService$$ExternalSyntheticLambda2;

    invoke-direct {p3, p0, p1}, Lru/stalker/anomaly/DownloadService$$ExternalSyntheticLambda2;-><init>(Lru/stalker/anomaly/DownloadService;Ljava/lang/String;)V

    invoke-virtual {p2, p3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 247
    :goto_4
    iput-object v1, p0, Lru/stalker/anomaly/DownloadService;->modDownload:Lru/stalker/anomaly/ModDownload;

    .line 248
    sget-object p2, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    iput-boolean v3, p2, Lru/stalker/anomaly/DownloadService$State;->running:Z

    .line 249
    iput-wide v4, p2, Lru/stalker/anomaly/DownloadService$State;->speed:J

    .line 250
    throw p1
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public onDestroy()V
    .locals 2

    .line 272
    iget-object v0, p0, Lru/stalker/anomaly/DownloadService;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 273
    iget-object v0, p0, Lru/stalker/anomaly/DownloadService;->main:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/anomaly/DownloadService;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 274
    iget-object v0, p0, Lru/stalker/anomaly/DownloadService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/anomaly/DownloadService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V

    .line 275
    :cond_0
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 16

    move-object/from16 v1, p0

    move-object/from16 v0, p1

    const/4 v7, 0x0

    if-nez v0, :cond_0

    move-object v2, v7

    goto :goto_0

    .line 69
    :cond_0
    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    .line 70
    :goto_0
    const-string v3, "ru.stalker.anomaly.download.STOP"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v8, 0x2

    const/4 v9, 0x1

    if-eqz v3, :cond_4

    .line 71
    iget-object v0, v1, Lru/stalker/anomaly/DownloadService;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v9}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 72
    iget-object v0, v1, Lru/stalker/anomaly/DownloadService;->download:Lru/stalker/anomaly/GameDownload;

    .line 73
    const-string v2, "download-abort"

    if-eqz v0, :cond_1

    new-instance v3, Ljava/lang/Thread;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lru/stalker/anomaly/DownloadService$$ExternalSyntheticLambda3;

    invoke-direct {v4, v0}, Lru/stalker/anomaly/DownloadService$$ExternalSyntheticLambda3;-><init>(Lru/stalker/anomaly/GameDownload;)V

    invoke-direct {v3, v4, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    .line 74
    :cond_1
    iget-object v0, v1, Lru/stalker/anomaly/DownloadService;->modDownload:Lru/stalker/anomaly/ModDownload;

    if-eqz v0, :cond_2

    .line 75
    new-instance v3, Ljava/lang/Thread;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lru/stalker/anomaly/DownloadService$$ExternalSyntheticLambda4;

    invoke-direct {v4, v0}, Lru/stalker/anomaly/DownloadService$$ExternalSyntheticLambda4;-><init>(Lru/stalker/anomaly/ModDownload;)V

    invoke-direct {v3, v4, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    .line 76
    :cond_2
    iget-object v0, v1, Lru/stalker/anomaly/DownloadService;->worker:Ljava/lang/Thread;

    if-nez v0, :cond_3

    invoke-virtual {v1}, Lru/stalker/anomaly/DownloadService;->stopSelf()V

    :cond_3
    return v8

    .line 79
    :cond_4
    const-string v3, "ru.stalker.anomaly.download.START"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_b

    iget-object v2, v1, Lru/stalker/anomaly/DownloadService;->worker:Ljava/lang/Thread;

    if-eqz v2, :cond_5

    goto/16 :goto_4

    .line 80
    :cond_5
    const-string v2, "link"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 81
    new-instance v11, Ljava/io/File;

    const-string v2, "dir"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v11, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 82
    const-string v2, "p2p"

    const/4 v12, 0x0

    invoke-virtual {v0, v2, v12}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result v13

    .line 83
    const-string v2, "mod"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    .line 84
    const-string v2, "parts"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v15

    if-eqz v14, :cond_6

    .line 85
    const-string v0, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u043c\u043e\u0434\u0430"

    goto :goto_1

    :cond_6
    const-string v0, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u0438\u0433\u0440\u044b"

    :goto_1
    iput-object v0, v1, Lru/stalker/anomaly/DownloadService;->title:Ljava/lang/String;

    .line 87
    invoke-direct {v1}, Lru/stalker/anomaly/DownloadService;->createChannel()V

    .line 88
    iget-object v2, v1, Lru/stalker/anomaly/DownloadService;->title:Ljava/lang/String;

    const/4 v5, 0x0

    const/4 v6, 0x1

    const-string v3, "\u041f\u043e\u0434\u0433\u043e\u0442\u043e\u0432\u043a\u0430\u2026"

    const/4 v4, 0x0

    invoke-direct/range {v1 .. v6}, Lru/stalker/anomaly/DownloadService;->build(Ljava/lang/String;Ljava/lang/String;IIZ)Landroid/app/Notification;

    move-result-object v0

    .line 93
    :try_start_0
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1d

    const/4 v4, 0x7

    if-lt v2, v3, :cond_7

    invoke-virtual {v1, v4, v0, v9}, Lru/stalker/anomaly/DownloadService;->startForeground(ILandroid/app/Notification;I)V

    goto :goto_2

    .line 94
    :cond_7
    invoke-virtual {v1, v4, v0}, Lru/stalker/anomaly/DownloadService;->startForeground(ILandroid/app/Notification;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    .line 96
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

    .line 99
    :goto_2
    const-string v0, "power"

    invoke-virtual {v1, v0}, Lru/stalker/anomaly/DownloadService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    .line 100
    const-string v2, "stalker:download"

    invoke-virtual {v0, v9, v2}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v0

    iput-object v0, v1, Lru/stalker/anomaly/DownloadService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    const-wide/32 v2, 0x1b77400

    .line 101
    invoke-virtual {v0, v2, v3}, Landroid/os/PowerManager$WakeLock;->acquire(J)V

    .line 103
    iget-object v0, v1, Lru/stalker/anomaly/DownloadService;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v12}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 104
    sget-object v0, Lru/stalker/anomaly/DownloadService;->state:Lru/stalker/anomaly/DownloadService$State;

    iput-boolean v9, v0, Lru/stalker/anomaly/DownloadService$State;->running:Z

    .line 105
    iput-boolean v12, v0, Lru/stalker/anomaly/DownloadService$State;->finished:Z

    .line 106
    iput-object v7, v0, Lru/stalker/anomaly/DownloadService$State;->error:Ljava/lang/String;

    if-eqz v13, :cond_8

    .line 107
    const-string v2, "\u0418\u0449\u0443 \u0434\u0440\u0443\u0433\u0438\u0445 \u0438\u0433\u0440\u043e\u043a\u043e\u0432\u2026"

    goto :goto_3

    :cond_8
    const-string v2, "\u041f\u0440\u043e\u0432\u0435\u0440\u044f\u044e \u0441\u0441\u044b\u043b\u043a\u0443\u2026"

    :goto_3
    iput-object v2, v0, Lru/stalker/anomaly/DownloadService$State;->status:Ljava/lang/String;

    .line 108
    iput-boolean v13, v0, Lru/stalker/anomaly/DownloadService$State;->p2p:Z

    .line 109
    iput v12, v0, Lru/stalker/anomaly/DownloadService$State;->web:I

    iput v12, v0, Lru/stalker/anomaly/DownloadService$State;->peers:I

    const/4 v2, -0x1

    .line 110
    iput v2, v0, Lru/stalker/anomaly/DownloadService$State;->swarm:I

    const-wide/16 v2, 0x0

    .line 111
    iput-wide v2, v0, Lru/stalker/anomaly/DownloadService$State;->speed:J

    iput-wide v2, v0, Lru/stalker/anomaly/DownloadService$State;->total:J

    iput-wide v2, v0, Lru/stalker/anomaly/DownloadService$State;->done:J

    .line 112
    const-string v2, ""

    iput-object v2, v0, Lru/stalker/anomaly/DownloadService$State;->file:Ljava/lang/String;

    .line 113
    iput-object v14, v0, Lru/stalker/anomaly/DownloadService$State;->mod:Ljava/lang/String;

    if-eqz v14, :cond_9

    .line 114
    const-string v2, "\u041f\u043e\u043b\u0443\u0447\u0430\u044e \u0441\u043f\u0438\u0441\u043e\u043a \u0444\u0430\u0439\u043b\u043e\u0432 \u043c\u043e\u0434\u0430\u2026"

    iput-object v2, v0, Lru/stalker/anomaly/DownloadService$State;->status:Ljava/lang/String;

    .line 115
    :cond_9
    const-string v0, "launcher_anomaly"

    const/4 v2, 0x4

    invoke-virtual {v1, v0, v2}, Lru/stalker/anomaly/DownloadService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v5

    .line 116
    iget-object v0, v1, Lru/stalker/anomaly/DownloadService;->main:Landroid/os/Handler;

    iget-object v2, v1, Lru/stalker/anomaly/DownloadService;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    if-eqz v14, :cond_a

    .line 119
    invoke-direct {v1, v11, v14, v15}, Lru/stalker/anomaly/DownloadService;->startModWorker(Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)V

    return v8

    .line 122
    :cond_a
    new-instance v6, Ljava/lang/Thread;

    new-instance v0, Lru/stalker/anomaly/DownloadService$$ExternalSyntheticLambda5;

    move-object v4, v10

    move-object v3, v11

    move v2, v13

    invoke-direct/range {v0 .. v5}, Lru/stalker/anomaly/DownloadService$$ExternalSyntheticLambda5;-><init>(Lru/stalker/anomaly/DownloadService;ZLjava/io/File;Ljava/lang/String;Landroid/content/SharedPreferences;)V

    const-string v2, "game-download"

    invoke-direct {v6, v0, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object v6, v1, Lru/stalker/anomaly/DownloadService;->worker:Ljava/lang/Thread;

    .line 194
    invoke-virtual {v6}, Ljava/lang/Thread;->start()V

    :cond_b
    :goto_4
    return v8
.end method
