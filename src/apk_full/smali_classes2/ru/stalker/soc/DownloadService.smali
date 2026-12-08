.class public Lru/stalker/soc/DownloadService;
.super Landroid/app/Service;
.source "DownloadService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/soc/DownloadService$State;
    }
.end annotation


# static fields
.field static final ACTION_START:Ljava/lang/String; = "ru.stalker.soc.download.START"

.field static final ACTION_STOP:Ljava/lang/String; = "ru.stalker.soc.download.STOP"

.field private static final CHANNEL:Ljava/lang/String; = "download"

.field static final EXTRA_DIR:Ljava/lang/String; = "dir"

.field static final EXTRA_LINK:Ljava/lang/String; = "link"

.field static final EXTRA_MOD:Ljava/lang/String; = "mod"

.field static final EXTRA_PARTS:Ljava/lang/String; = "parts"

.field private static final NOTIFY_ID:I = 0x7

.field static final state:Lru/stalker/soc/DownloadService$State;


# instance fields
.field private volatile download:Lru/stalker/soc/GameDownload;

.field private final main:Landroid/os/Handler;

.field private volatile modDownload:Lru/stalker/soc/ModDownload;

.field private final stop:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final tick:Ljava/lang/Runnable;

.field private title:Ljava/lang/String;

.field private wakeLock:Landroid/os/PowerManager$WakeLock;

.field private worker:Ljava/lang/Thread;


# direct methods
.method static bridge synthetic -$$Nest$fgetmain(Lru/stalker/soc/DownloadService;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lru/stalker/soc/DownloadService;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mnotifyProgress(Lru/stalker/soc/DownloadService;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/soc/DownloadService;->notifyProgress()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 45
    new-instance v0, Lru/stalker/soc/DownloadService$State;

    invoke-direct {v0}, Lru/stalker/soc/DownloadService$State;-><init>()V

    sput-object v0, Lru/stalker/soc/DownloadService;->state:Lru/stalker/soc/DownloadService$State;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 26
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 47
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lru/stalker/soc/DownloadService;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 48
    const-string v0, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u0438\u0433\u0440\u044b"

    iput-object v0, p0, Lru/stalker/soc/DownloadService;->title:Ljava/lang/String;

    .line 53
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lru/stalker/soc/DownloadService;->main:Landroid/os/Handler;

    .line 54
    new-instance v0, Lru/stalker/soc/DownloadService$1;

    invoke-direct {v0, p0}, Lru/stalker/soc/DownloadService$1;-><init>(Lru/stalker/soc/DownloadService;)V

    iput-object v0, p0, Lru/stalker/soc/DownloadService;->tick:Ljava/lang/Runnable;

    return-void
.end method

.method private build(Ljava/lang/String;Ljava/lang/String;IIZ)Landroid/app/Notification;
    .locals 5

    .line 247
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lru/stalker/soc/LauncherActivity;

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

    .line 248
    invoke-static {p0, v4, v0, v1}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 249
    new-instance v1, Landroid/app/Notification$Builder;

    invoke-direct {v1, p0, v3}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 250
    invoke-virtual {v1, p1}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 251
    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p1

    new-instance v3, Landroid/app/Notification$BigTextStyle;

    invoke-direct {v3}, Landroid/app/Notification$BigTextStyle;-><init>()V

    .line 252
    invoke-virtual {v3, p2}, Landroid/app/Notification$BigTextStyle;->bigText(Ljava/lang/CharSequence;)Landroid/app/Notification$BigTextStyle;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    move-result-object p1

    if-eqz p5, :cond_0

    const p2, 0x1080081

    goto :goto_0

    :cond_0
    const p2, 0x1080082

    .line 253
    :goto_0
    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 254
    invoke-virtual {p1, v0}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 255
    invoke-virtual {p1, p5}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 256
    invoke-virtual {p1, v2}, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;

    move-result-object p1

    xor-int/lit8 p2, p5, 0x1

    .line 257
    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    if-eqz p5, :cond_1

    if-lez p3, :cond_1

    .line 258
    invoke-virtual {v1, p3, p4, v4}, Landroid/app/Notification$Builder;->setProgress(IIZ)Landroid/app/Notification$Builder;

    goto :goto_1

    :cond_1
    if-eqz p5, :cond_2

    .line 259
    invoke-virtual {v1, v4, v4, v2}, Landroid/app/Notification$Builder;->setProgress(IIZ)Landroid/app/Notification$Builder;

    :cond_2
    :goto_1
    if-eqz p5, :cond_3

    .line 261
    new-instance p1, Landroid/content/Intent;

    const-class p2, Lru/stalker/soc/DownloadService;

    invoke-direct {p1, p0, p2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string p2, "ru.stalker.soc.download.STOP"

    invoke-virtual {p1, p2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const/high16 p2, 0x4000000

    .line 262
    invoke-static {p0, v2, p1, p2}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p1

    .line 263
    new-instance p2, Landroid/app/Notification$Action$Builder;

    const/4 p3, 0x0

    const-string p4, "\u041e\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c"

    invoke-direct {p2, p3, p4, p1}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    invoke-virtual {p2}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    .line 265
    :cond_3
    invoke-virtual {v1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p1

    return-object p1
.end method

.method private createChannel()V
    .locals 5

    .line 240
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Lru/stalker/soc/DownloadService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 241
    new-instance v1, Landroid/app/NotificationChannel;

    const-string v2, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u0438\u0433\u0440\u044b"

    const/4 v3, 0x2

    const-string v4, "download"

    invoke-direct {v1, v4, v2, v3}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    const/4 v2, 0x0

    .line 242
    invoke-virtual {v1, v2}, Landroid/app/NotificationChannel;->setShowBadge(Z)V

    .line 243
    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    return-void
.end method

.method static describe(Lru/stalker/soc/DownloadService$State;)Ljava/lang/String;
    .locals 11

    .line 216
    iget-wide v0, p0, Lru/stalker/soc/DownloadService$State;->done:J

    iget-wide v2, p0, Lru/stalker/soc/DownloadService$State;->total:J

    iget-wide v4, p0, Lru/stalker/soc/DownloadService$State;->speed:J

    .line 217
    iget-object p0, p0, Lru/stalker/soc/DownloadService$State;->file:Ljava/lang/String;

    .line 218
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 219
    const-string v7, "  \u00b7  "

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_0

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 220
    :cond_0
    invoke-static {v0, v1}, Lru/stalker/soc/DownloadService;->gb(J)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide/16 v8, 0x0

    cmp-long p0, v2, v8

    if-lez p0, :cond_1

    .line 221
    const-string p0, " \u0438\u0437 "

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2, v3}, Lru/stalker/soc/DownloadService;->gb(J)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 222
    :cond_1
    const-string p0, " \u0413\u0411"

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    cmp-long p0, v4, v8

    if-lez p0, :cond_4

    .line 224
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

    if-lez p0, :cond_4

    sub-long/2addr v2, v0

    .line 226
    div-long/2addr v2, v4

    .line 227
    const-string p0, "  \u00b7  \u043e\u0441\u0442\u0430\u043b\u043e\u0441\u044c "

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide/16 v0, 0xe10

    cmp-long p0, v2, v0

    const-string v4, " \u043c\u0438\u043d"

    const-wide/16 v7, 0x3c

    if-ltz p0, :cond_2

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

    :cond_2
    cmp-long p0, v2, v7

    if-ltz p0, :cond_3

    .line 228
    div-long/2addr v2, v7

    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    invoke-virtual {p0, v4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    goto :goto_0

    :cond_3
    new-instance p0, Ljava/lang/StringBuilder;

    invoke-direct {p0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {p0, v2, v3}, Ljava/lang/StringBuilder;->append(J)Ljava/lang/StringBuilder;

    const-string v0, " \u0441"

    invoke-virtual {p0, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    :goto_0
    invoke-virtual {p0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    .line 227
    :goto_1
    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 231
    :cond_4
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private finish(Ljava/lang/String;)V
    .locals 7

    .line 175
    iget-object v0, p0, Lru/stalker/soc/DownloadService;->main:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/soc/DownloadService;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 176
    iget-object v0, p0, Lru/stalker/soc/DownloadService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/soc/DownloadService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V

    :cond_0
    const/4 v0, 0x1

    .line 177
    invoke-virtual {p0, v0}, Lru/stalker/soc/DownloadService;->stopForeground(I)V

    if-eqz p1, :cond_1

    .line 180
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Lru/stalker/soc/DownloadService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 181
    const-string v2, "S.T.A.L.K.E.R."

    const/4 v4, 0x0

    move-object v1, p0

    move-object v3, p1

    invoke-direct/range {v1 .. v6}, Lru/stalker/soc/DownloadService;->build(Ljava/lang/String;Ljava/lang/String;IIZ)Landroid/app/Notification;

    move-result-object p1

    const/16 v2, 0x8

    invoke-virtual {v0, v2, p1}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    goto :goto_0

    :cond_1
    move-object v1, p0

    :goto_0
    const/4 p1, 0x0

    .line 183
    iput-object p1, v1, Lru/stalker/soc/DownloadService;->worker:Ljava/lang/Thread;

    .line 184
    invoke-virtual {p0}, Lru/stalker/soc/DownloadService;->stopSelf()V

    return-void
.end method

.method private static gb(J)Ljava/lang/String;
    .locals 3

    .line 235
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

    .line 201
    sget-object v0, Lru/stalker/soc/DownloadService;->state:Lru/stalker/soc/DownloadService$State;

    iget-object v1, v0, Lru/stalker/soc/DownloadService$State;->status:Ljava/lang/String;

    .line 203
    iget-wide v2, v0, Lru/stalker/soc/DownloadService$State;->done:J

    iget-wide v4, v0, Lru/stalker/soc/DownloadService$State;->total:J

    const-wide/16 v6, 0x0

    cmp-long v6, v4, v6

    if-lez v6, :cond_0

    const-wide/16 v6, 0x3e8

    mul-long/2addr v2, v6

    .line 206
    div-long/2addr v2, v4

    invoke-static {v6, v7, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    long-to-int v1, v1

    .line 207
    invoke-static {v0}, Lru/stalker/soc/DownloadService;->describe(Lru/stalker/soc/DownloadService$State;)Ljava/lang/String;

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

    .line 209
    :goto_0
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Lru/stalker/soc/DownloadService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 210
    iget-object v3, p0, Lru/stalker/soc/DownloadService;->title:Ljava/lang/String;

    const/4 v7, 0x1

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Lru/stalker/soc/DownloadService;->build(Ljava/lang/String;Ljava/lang/String;IIZ)Landroid/app/Notification;

    move-result-object v1

    const/4 v2, 0x7

    invoke-virtual {v0, v2, v1}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    return-void
.end method


# virtual methods
.method synthetic lambda$onStartCommand$0$ru-stalker-soc-DownloadService(Ljava/lang/String;)V
    .locals 0

    .line 168
    invoke-direct {p0, p1}, Lru/stalker/soc/DownloadService;->finish(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onStartCommand$1$ru-stalker-soc-DownloadService(Ljava/lang/String;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Landroid/content/SharedPreferences;)V
    .locals 13

    .line 0
    move-object/from16 v0, p3

    .line 109
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v1

    const/4 v3, 0x2

    new-array v3, v3, [J

    const/4 v4, 0x0

    aput-wide v1, v3, v4

    const/4 v1, 0x1

    const-wide/16 v5, 0x0

    aput-wide v5, v3, v1

    .line 110
    new-instance v11, Lru/stalker/soc/DownloadService$2;

    invoke-direct {v11, p0, v3}, Lru/stalker/soc/DownloadService$2;-><init>(Lru/stalker/soc/DownloadService;[J)V

    const/4 v2, 0x0

    if-eqz p1, :cond_5

    .line 130
    :try_start_0
    invoke-static {p2}, Lru/stalker/soc/ModDownload;->fetch(Ljava/io/File;)Ljava/util/List;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object v3

    move-object v9, v2

    :cond_0
    :goto_0
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v7

    if-eqz v7, :cond_1

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v7

    check-cast v7, Lru/stalker/soc/ModDownload$Mod;

    iget-object v8, v7, Lru/stalker/soc/ModDownload$Mod;->id:Ljava/lang/String;

    invoke-virtual {v8, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v8

    if-eqz v8, :cond_0

    move-object v9, v7

    goto :goto_0

    :cond_1
    if-eqz v9, :cond_4

    .line 132
    new-instance v10, Ljava/util/HashSet;

    invoke-direct {v10}, Ljava/util/HashSet;-><init>()V

    if-eqz v0, :cond_3

    .line 133
    const-string p1, ","

    invoke-virtual {v0, p1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length v0, p1

    move v3, v4

    :goto_1
    if-ge v3, v0, :cond_3

    aget-object v7, p1, v3

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_2

    invoke-interface {v10, v7}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_2
    add-int/lit8 v3, v3, 0x1

    goto :goto_1

    .line 134
    :cond_3
    new-instance v7, Lru/stalker/soc/ModDownload;

    iget-object v12, p0, Lru/stalker/soc/DownloadService;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    move-object v8, p2

    invoke-direct/range {v7 .. v12}, Lru/stalker/soc/ModDownload;-><init>(Ljava/io/File;Lru/stalker/soc/ModDownload$Mod;Ljava/util/Set;Lru/stalker/soc/GameDownload$Listener;Ljava/util/concurrent/atomic/AtomicBoolean;)V

    iput-object v7, p0, Lru/stalker/soc/DownloadService;->modDownload:Lru/stalker/soc/ModDownload;

    .line 135
    iget-object p1, p0, Lru/stalker/soc/DownloadService;->modDownload:Lru/stalker/soc/ModDownload;

    invoke-virtual {p1}, Lru/stalker/soc/ModDownload;->run()V

    .line 136
    sget-object p1, Lru/stalker/soc/DownloadService;->state:Lru/stalker/soc/DownloadService$State;

    iput-boolean v1, p1, Lru/stalker/soc/DownloadService$State;->finished:Z

    .line 137
    iget-object v0, v9, Lru/stalker/soc/ModDownload$Mod;->title:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    invoke-direct {v1}, Ljava/lang/StringBuilder;-><init>()V

    const-string v3, "\u041c\u043e\u0434 \u00ab"

    invoke-virtual {v1, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "\u00bb \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d"

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    iput-object v0, p1, Lru/stalker/soc/DownloadService$State;->status:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_1
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 139
    :try_start_1
    new-instance p1, Ljava/io/File;

    invoke-static {p2}, Lru/stalker/soc/GameFiles;->appdata(Ljava/io/File;)Ljava/io/File;

    move-result-object v0

    const-string v1, "shop"

    invoke-direct {p1, v0, v1}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iget-object v0, v9, Lru/stalker/soc/ModDownload$Mod;->id:Ljava/lang/String;

    iget-object v1, v9, Lru/stalker/soc/ModDownload$Mod;->version:Ljava/lang/String;

    invoke-static {p0, p1, v0, v1}, Lru/stalker/soc/ModApi;->installed(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Lru/stalker/soc/ModApi$Stat;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_2

    .line 131
    :cond_4
    :try_start_2
    new-instance p1, Lru/stalker/soc/GameDownload$Fatal;

    const-string v0, "\u041c\u043e\u0434\u0430 \u0431\u043e\u043b\u044c\u0448\u0435 \u043d\u0435\u0442 \u043d\u0430 \u0441\u0435\u0440\u0432\u0435\u0440\u0435."

    invoke-direct {p1, v0}, Lru/stalker/soc/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw p1

    .line 144
    :cond_5
    new-instance v7, Lru/stalker/soc/GameDownload;

    iget-object v12, p0, Lru/stalker/soc/DownloadService;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    move-object v8, p2

    move-object/from16 v9, p4

    move-object/from16 v10, p5

    invoke-direct/range {v7 .. v12}, Lru/stalker/soc/GameDownload;-><init>(Ljava/io/File;Ljava/lang/String;Landroid/content/SharedPreferences;Lru/stalker/soc/GameDownload$Listener;Ljava/util/concurrent/atomic/AtomicBoolean;)V

    iput-object v7, p0, Lru/stalker/soc/DownloadService;->download:Lru/stalker/soc/GameDownload;

    .line 145
    iget-object p1, p0, Lru/stalker/soc/DownloadService;->download:Lru/stalker/soc/GameDownload;

    invoke-virtual {p1}, Lru/stalker/soc/GameDownload;->run()V

    .line 146
    invoke-interface/range {p5 .. p5}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "game_dir"

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object v3

    invoke-interface {p1, v0, v3}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 147
    sget-object p1, Lru/stalker/soc/DownloadService;->state:Lru/stalker/soc/DownloadService$State;

    iput-boolean v1, p1, Lru/stalker/soc/DownloadService$State;->finished:Z

    .line 148
    const-string v0, "\u0418\u0433\u0440\u0430 \u0437\u0430\u0433\u0440\u0443\u0436\u0435\u043d\u0430 \u2014 \u043c\u043e\u0436\u043d\u043e \u0438\u0433\u0440\u0430\u0442\u044c"

    iput-object v0, p1, Lru/stalker/soc/DownloadService$State;->status:Ljava/lang/String;

    .line 150
    :catch_0
    :goto_2
    sget-object p1, Lru/stalker/soc/DownloadService;->state:Lru/stalker/soc/DownloadService$State;

    iget-object v0, p1, Lru/stalker/soc/DownloadService$State;->status:Ljava/lang/String;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_1
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 162
    iput-object v2, p0, Lru/stalker/soc/DownloadService;->download:Lru/stalker/soc/GameDownload;

    .line 163
    iput-object v2, p0, Lru/stalker/soc/DownloadService;->modDownload:Lru/stalker/soc/ModDownload;

    goto :goto_5

    :catchall_0
    move-exception v0

    move-object p1, v0

    goto :goto_6

    :catch_1
    move-exception v0

    move-object p1, v0

    .line 152
    :try_start_3
    iget-object v0, p0, Lru/stalker/soc/DownloadService;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result v0

    if-eqz v0, :cond_6

    .line 154
    sget-object p1, Lru/stalker/soc/DownloadService;->state:Lru/stalker/soc/DownloadService$State;

    const-string v0, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u043e\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u0430. \u00ab\u0421\u043a\u0430\u0447\u0430\u0442\u044c\u00bb \u043f\u0440\u043e\u0434\u043e\u043b\u0436\u0438\u0442 \u0441 \u0442\u043e\u0433\u043e \u0436\u0435 \u043c\u0435\u0441\u0442\u0430."

    iput-object v0, p1, Lru/stalker/soc/DownloadService$State;->status:Ljava/lang/String;

    move-object v0, v2

    goto :goto_4

    .line 157
    :cond_6
    sget-object v0, Lru/stalker/soc/DownloadService;->state:Lru/stalker/soc/DownloadService$State;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v1

    if-nez v1, :cond_7

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_3

    :cond_7
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    :goto_3
    iput-object p1, v0, Lru/stalker/soc/DownloadService$State;->error:Ljava/lang/String;

    .line 158
    const-string p1, ""

    iput-object p1, v0, Lru/stalker/soc/DownloadService$State;->status:Ljava/lang/String;

    .line 159
    iget-object p1, v0, Lru/stalker/soc/DownloadService$State;->error:Ljava/lang/String;

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v1, "\u041e\u0448\u0438\u0431\u043a\u0430: "

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    move-object v0, p1

    .line 162
    :goto_4
    iput-object v2, p0, Lru/stalker/soc/DownloadService;->download:Lru/stalker/soc/GameDownload;

    .line 163
    iput-object v2, p0, Lru/stalker/soc/DownloadService;->modDownload:Lru/stalker/soc/ModDownload;

    .line 164
    sget-object p1, Lru/stalker/soc/DownloadService;->state:Lru/stalker/soc/DownloadService$State;

    :goto_5
    iput-boolean v4, p1, Lru/stalker/soc/DownloadService$State;->running:Z

    .line 165
    iput-wide v5, p1, Lru/stalker/soc/DownloadService$State;->speed:J

    .line 168
    iget-object p1, p0, Lru/stalker/soc/DownloadService;->main:Landroid/os/Handler;

    new-instance v1, Lru/stalker/soc/DownloadService$$ExternalSyntheticLambda3;

    invoke-direct {v1, p0, v0}, Lru/stalker/soc/DownloadService$$ExternalSyntheticLambda3;-><init>(Lru/stalker/soc/DownloadService;Ljava/lang/String;)V

    invoke-virtual {p1, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 162
    :goto_6
    iput-object v2, p0, Lru/stalker/soc/DownloadService;->download:Lru/stalker/soc/GameDownload;

    .line 163
    iput-object v2, p0, Lru/stalker/soc/DownloadService;->modDownload:Lru/stalker/soc/ModDownload;

    .line 164
    sget-object v0, Lru/stalker/soc/DownloadService;->state:Lru/stalker/soc/DownloadService$State;

    iput-boolean v4, v0, Lru/stalker/soc/DownloadService$State;->running:Z

    .line 165
    iput-wide v5, v0, Lru/stalker/soc/DownloadService$State;->speed:J

    .line 166
    throw p1
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public onDestroy()V
    .locals 2

    .line 189
    iget-object v0, p0, Lru/stalker/soc/DownloadService;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 190
    iget-object v0, p0, Lru/stalker/soc/DownloadService;->main:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/soc/DownloadService;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 191
    iget-object v0, p0, Lru/stalker/soc/DownloadService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/soc/DownloadService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V

    .line 192
    :cond_0
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 14

    const/4 v7, 0x0

    if-nez p1, :cond_0

    move-object v2, v7

    goto :goto_0

    .line 64
    :cond_0
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    .line 65
    :goto_0
    const-string v3, "ru.stalker.soc.download.STOP"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v8, 0x2

    const/4 v9, 0x1

    if-eqz v3, :cond_4

    .line 66
    iget-object v0, p0, Lru/stalker/soc/DownloadService;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v9}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 67
    iget-object v0, p0, Lru/stalker/soc/DownloadService;->download:Lru/stalker/soc/GameDownload;

    .line 68
    const-string v2, "download-abort"

    if-eqz v0, :cond_1

    new-instance v3, Ljava/lang/Thread;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lru/stalker/soc/DownloadService$$ExternalSyntheticLambda0;

    invoke-direct {v4, v0}, Lru/stalker/soc/DownloadService$$ExternalSyntheticLambda0;-><init>(Lru/stalker/soc/GameDownload;)V

    invoke-direct {v3, v4, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    .line 69
    :cond_1
    iget-object v0, p0, Lru/stalker/soc/DownloadService;->modDownload:Lru/stalker/soc/ModDownload;

    if-eqz v0, :cond_2

    .line 70
    new-instance v3, Ljava/lang/Thread;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lru/stalker/soc/DownloadService$$ExternalSyntheticLambda1;

    invoke-direct {v4, v0}, Lru/stalker/soc/DownloadService$$ExternalSyntheticLambda1;-><init>(Lru/stalker/soc/ModDownload;)V

    invoke-direct {v3, v4, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    .line 71
    :cond_2
    iget-object v0, p0, Lru/stalker/soc/DownloadService;->worker:Ljava/lang/Thread;

    if-nez v0, :cond_3

    invoke-virtual {p0}, Lru/stalker/soc/DownloadService;->stopSelf()V

    :cond_3
    return v8

    .line 74
    :cond_4
    const-string v3, "ru.stalker.soc.download.START"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_9

    iget-object v2, p0, Lru/stalker/soc/DownloadService;->worker:Ljava/lang/Thread;

    if-eqz v2, :cond_5

    goto/16 :goto_4

    .line 75
    :cond_5
    const-string v2, "link"

    invoke-virtual {p1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 76
    new-instance v11, Ljava/io/File;

    const-string v2, "dir"

    invoke-virtual {p1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v11, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 77
    const-string v2, "mod"

    invoke-virtual {p1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 78
    const-string v2, "parts"

    invoke-virtual {p1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    if-eqz v12, :cond_6

    .line 79
    const-string v0, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u043c\u043e\u0434\u0430"

    goto :goto_1

    :cond_6
    const-string v0, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u0438\u0433\u0440\u044b"

    :goto_1
    iput-object v0, p0, Lru/stalker/soc/DownloadService;->title:Ljava/lang/String;

    .line 81
    invoke-direct {p0}, Lru/stalker/soc/DownloadService;->createChannel()V

    .line 82
    iget-object v2, p0, Lru/stalker/soc/DownloadService;->title:Ljava/lang/String;

    const/4 v5, 0x0

    const/4 v6, 0x1

    const-string v3, "\u041f\u043e\u0434\u0433\u043e\u0442\u043e\u0432\u043a\u0430\u2026"

    const/4 v4, 0x0

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lru/stalker/soc/DownloadService;->build(Ljava/lang/String;Ljava/lang/String;IIZ)Landroid/app/Notification;

    move-result-object v0

    .line 87
    :try_start_0
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1d

    const/4 v4, 0x7

    if-lt v2, v3, :cond_7

    invoke-virtual {p0, v4, v0, v9}, Lru/stalker/soc/DownloadService;->startForeground(ILandroid/app/Notification;I)V

    goto :goto_2

    .line 88
    :cond_7
    invoke-virtual {p0, v4, v0}, Lru/stalker/soc/DownloadService;->startForeground(ILandroid/app/Notification;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    .line 90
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

    .line 93
    :goto_2
    const-string v0, "power"

    invoke-virtual {p0, v0}, Lru/stalker/soc/DownloadService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    .line 94
    const-string v2, "stalker:download"

    invoke-virtual {v0, v9, v2}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/soc/DownloadService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    const-wide/32 v2, 0x1b77400

    .line 95
    invoke-virtual {v0, v2, v3}, Landroid/os/PowerManager$WakeLock;->acquire(J)V

    .line 97
    iget-object v0, p0, Lru/stalker/soc/DownloadService;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 98
    sget-object v0, Lru/stalker/soc/DownloadService;->state:Lru/stalker/soc/DownloadService$State;

    iput-boolean v9, v0, Lru/stalker/soc/DownloadService$State;->running:Z

    .line 99
    iput-boolean v2, v0, Lru/stalker/soc/DownloadService$State;->finished:Z

    .line 100
    iput-object v7, v0, Lru/stalker/soc/DownloadService$State;->error:Ljava/lang/String;

    if-eqz v12, :cond_8

    .line 101
    const-string v2, "\u041f\u043e\u043b\u0443\u0447\u0430\u044e \u0441\u043f\u0438\u0441\u043e\u043a \u0444\u0430\u0439\u043b\u043e\u0432 \u043c\u043e\u0434\u0430\u2026"

    goto :goto_3

    :cond_8
    const-string v2, "\u041f\u0440\u043e\u0432\u0435\u0440\u044f\u044e \u0441\u0441\u044b\u043b\u043a\u0443\u2026"

    :goto_3
    iput-object v2, v0, Lru/stalker/soc/DownloadService$State;->status:Ljava/lang/String;

    .line 102
    iput-object v12, v0, Lru/stalker/soc/DownloadService$State;->mod:Ljava/lang/String;

    const-wide/16 v2, 0x0

    .line 103
    iput-wide v2, v0, Lru/stalker/soc/DownloadService$State;->speed:J

    iput-wide v2, v0, Lru/stalker/soc/DownloadService$State;->total:J

    iput-wide v2, v0, Lru/stalker/soc/DownloadService$State;->done:J

    .line 104
    const-string v2, ""

    iput-object v2, v0, Lru/stalker/soc/DownloadService$State;->file:Ljava/lang/String;

    .line 105
    const-string v0, "launcher"

    const/4 v2, 0x4

    invoke-virtual {p0, v0, v2}, Lru/stalker/soc/DownloadService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v6

    .line 106
    iget-object v0, p0, Lru/stalker/soc/DownloadService;->main:Landroid/os/Handler;

    iget-object v2, p0, Lru/stalker/soc/DownloadService;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 108
    new-instance v7, Ljava/lang/Thread;

    new-instance v0, Lru/stalker/soc/DownloadService$$ExternalSyntheticLambda2;

    move-object v1, p0

    move-object v5, v10

    move-object v3, v11

    move-object v2, v12

    move-object v4, v13

    invoke-direct/range {v0 .. v6}, Lru/stalker/soc/DownloadService$$ExternalSyntheticLambda2;-><init>(Lru/stalker/soc/DownloadService;Ljava/lang/String;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Landroid/content/SharedPreferences;)V

    const-string v2, "game-download"

    invoke-direct {v7, v0, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object v7, p0, Lru/stalker/soc/DownloadService;->worker:Ljava/lang/Thread;

    .line 170
    invoke-virtual {v7}, Ljava/lang/Thread;->start()V

    :cond_9
    :goto_4
    return v8
.end method
