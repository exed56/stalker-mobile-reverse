.class public Lru/stalker/cop/DownloadService;
.super Landroid/app/Service;
.source "DownloadService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/cop/DownloadService$State;
    }
.end annotation


# static fields
.field static final ACTION_START:Ljava/lang/String; = "ru.stalker.cop.download.START"

.field static final ACTION_STOP:Ljava/lang/String; = "ru.stalker.cop.download.STOP"

.field private static final CHANNEL:Ljava/lang/String; = "download"

.field static final EXTRA_DIR:Ljava/lang/String; = "dir"

.field static final EXTRA_LINK:Ljava/lang/String; = "link"

.field static final EXTRA_MAPS:Ljava/lang/String; = "maps"

.field static final EXTRA_MOD:Ljava/lang/String; = "mod"

.field static final EXTRA_PARTS:Ljava/lang/String; = "parts"

.field private static final NOTIFY_ID:I = 0x7

.field static final state:Lru/stalker/cop/DownloadService$State;


# instance fields
.field private volatile download:Lru/stalker/cop/GameDownload;

.field private final main:Landroid/os/Handler;

.field private volatile modDownload:Lru/stalker/cop/ModDownload;

.field private final stop:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final tick:Ljava/lang/Runnable;

.field private title:Ljava/lang/String;

.field private wakeLock:Landroid/os/PowerManager$WakeLock;

.field private worker:Ljava/lang/Thread;


# direct methods
.method static bridge synthetic -$$Nest$fgetmain(Lru/stalker/cop/DownloadService;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lru/stalker/cop/DownloadService;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mnotifyProgress(Lru/stalker/cop/DownloadService;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/cop/DownloadService;->notifyProgress()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 46
    new-instance v0, Lru/stalker/cop/DownloadService$State;

    invoke-direct {v0}, Lru/stalker/cop/DownloadService$State;-><init>()V

    sput-object v0, Lru/stalker/cop/DownloadService;->state:Lru/stalker/cop/DownloadService$State;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 26
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 48
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lru/stalker/cop/DownloadService;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 49
    const-string v0, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u0438\u0433\u0440\u044b"

    iput-object v0, p0, Lru/stalker/cop/DownloadService;->title:Ljava/lang/String;

    .line 54
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lru/stalker/cop/DownloadService;->main:Landroid/os/Handler;

    .line 55
    new-instance v0, Lru/stalker/cop/DownloadService$1;

    invoke-direct {v0, p0}, Lru/stalker/cop/DownloadService$1;-><init>(Lru/stalker/cop/DownloadService;)V

    iput-object v0, p0, Lru/stalker/cop/DownloadService;->tick:Ljava/lang/Runnable;

    return-void
.end method

.method private build(Ljava/lang/String;Ljava/lang/String;IIZ)Landroid/app/Notification;
    .locals 5

    .line 256
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lru/stalker/cop/LauncherActivity;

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

    .line 257
    invoke-static {p0, v4, v0, v1}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 258
    new-instance v1, Landroid/app/Notification$Builder;

    invoke-direct {v1, p0, v3}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 259
    invoke-virtual {v1, p1}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 260
    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p1

    new-instance v3, Landroid/app/Notification$BigTextStyle;

    invoke-direct {v3}, Landroid/app/Notification$BigTextStyle;-><init>()V

    .line 261
    invoke-virtual {v3, p2}, Landroid/app/Notification$BigTextStyle;->bigText(Ljava/lang/CharSequence;)Landroid/app/Notification$BigTextStyle;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    move-result-object p1

    if-eqz p5, :cond_0

    const p2, 0x1080081

    goto :goto_0

    :cond_0
    const p2, 0x1080082

    .line 262
    :goto_0
    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 263
    invoke-virtual {p1, v0}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 264
    invoke-virtual {p1, p5}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 265
    invoke-virtual {p1, v2}, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;

    move-result-object p1

    xor-int/lit8 p2, p5, 0x1

    .line 266
    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    if-eqz p5, :cond_1

    if-lez p3, :cond_1

    .line 267
    invoke-virtual {v1, p3, p4, v4}, Landroid/app/Notification$Builder;->setProgress(IIZ)Landroid/app/Notification$Builder;

    goto :goto_1

    :cond_1
    if-eqz p5, :cond_2

    .line 268
    invoke-virtual {v1, v4, v4, v2}, Landroid/app/Notification$Builder;->setProgress(IIZ)Landroid/app/Notification$Builder;

    :cond_2
    :goto_1
    if-eqz p5, :cond_3

    .line 270
    new-instance p1, Landroid/content/Intent;

    const-class p2, Lru/stalker/cop/DownloadService;

    invoke-direct {p1, p0, p2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string p2, "ru.stalker.cop.download.STOP"

    invoke-virtual {p1, p2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const/high16 p2, 0x4000000

    .line 271
    invoke-static {p0, v2, p1, p2}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p1

    .line 272
    new-instance p2, Landroid/app/Notification$Action$Builder;

    const/4 p3, 0x0

    const-string p4, "\u041e\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c"

    invoke-direct {p2, p3, p4, p1}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    invoke-virtual {p2}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    .line 274
    :cond_3
    invoke-virtual {v1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p1

    return-object p1
.end method

.method private createChannel()V
    .locals 5

    .line 249
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Lru/stalker/cop/DownloadService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 250
    new-instance v1, Landroid/app/NotificationChannel;

    const-string v2, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u0438\u0433\u0440\u044b"

    const/4 v3, 0x2

    const-string v4, "download"

    invoke-direct {v1, v4, v2, v3}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    const/4 v2, 0x0

    .line 251
    invoke-virtual {v1, v2}, Landroid/app/NotificationChannel;->setShowBadge(Z)V

    .line 252
    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    return-void
.end method

.method static describe(Lru/stalker/cop/DownloadService$State;)Ljava/lang/String;
    .locals 11

    .line 225
    iget-wide v0, p0, Lru/stalker/cop/DownloadService$State;->done:J

    iget-wide v2, p0, Lru/stalker/cop/DownloadService$State;->total:J

    iget-wide v4, p0, Lru/stalker/cop/DownloadService$State;->speed:J

    .line 226
    iget-object p0, p0, Lru/stalker/cop/DownloadService$State;->file:Ljava/lang/String;

    .line 227
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 228
    const-string v7, "  \u00b7  "

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_0

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 229
    :cond_0
    invoke-static {v0, v1}, Lru/stalker/cop/DownloadService;->gb(J)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide/16 v8, 0x0

    cmp-long p0, v2, v8

    if-lez p0, :cond_1

    .line 230
    const-string p0, " \u0438\u0437 "

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2, v3}, Lru/stalker/cop/DownloadService;->gb(J)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 231
    :cond_1
    const-string p0, " \u0413\u0411"

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    cmp-long p0, v4, v8

    if-lez p0, :cond_4

    .line 233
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

    .line 235
    div-long/2addr v2, v4

    .line 236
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

    .line 237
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

    .line 236
    :goto_1
    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 240
    :cond_4
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private finish(Ljava/lang/String;)V
    .locals 7

    .line 184
    iget-object v0, p0, Lru/stalker/cop/DownloadService;->main:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/cop/DownloadService;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 185
    iget-object v0, p0, Lru/stalker/cop/DownloadService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/cop/DownloadService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V

    :cond_0
    const/4 v0, 0x1

    .line 186
    invoke-virtual {p0, v0}, Lru/stalker/cop/DownloadService;->stopForeground(I)V

    if-eqz p1, :cond_1

    .line 189
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Lru/stalker/cop/DownloadService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 190
    const-string v2, "S.T.A.L.K.E.R."

    const/4 v4, 0x0

    move-object v1, p0

    move-object v3, p1

    invoke-direct/range {v1 .. v6}, Lru/stalker/cop/DownloadService;->build(Ljava/lang/String;Ljava/lang/String;IIZ)Landroid/app/Notification;

    move-result-object p1

    const/16 v2, 0x8

    invoke-virtual {v0, v2, p1}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    goto :goto_0

    :cond_1
    move-object v1, p0

    :goto_0
    const/4 p1, 0x0

    .line 192
    iput-object p1, v1, Lru/stalker/cop/DownloadService;->worker:Ljava/lang/Thread;

    .line 193
    invoke-virtual {p0}, Lru/stalker/cop/DownloadService;->stopSelf()V

    return-void
.end method

.method private static gb(J)Ljava/lang/String;
    .locals 3

    .line 244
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

    .line 210
    sget-object v0, Lru/stalker/cop/DownloadService;->state:Lru/stalker/cop/DownloadService$State;

    iget-object v1, v0, Lru/stalker/cop/DownloadService$State;->status:Ljava/lang/String;

    .line 212
    iget-wide v2, v0, Lru/stalker/cop/DownloadService$State;->done:J

    iget-wide v4, v0, Lru/stalker/cop/DownloadService$State;->total:J

    const-wide/16 v6, 0x0

    cmp-long v6, v4, v6

    if-lez v6, :cond_0

    const-wide/16 v6, 0x3e8

    mul-long/2addr v2, v6

    .line 215
    div-long/2addr v2, v4

    invoke-static {v6, v7, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    long-to-int v1, v1

    .line 216
    invoke-static {v0}, Lru/stalker/cop/DownloadService;->describe(Lru/stalker/cop/DownloadService$State;)Ljava/lang/String;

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

    .line 218
    :goto_0
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Lru/stalker/cop/DownloadService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 219
    iget-object v3, p0, Lru/stalker/cop/DownloadService;->title:Ljava/lang/String;

    const/4 v7, 0x1

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Lru/stalker/cop/DownloadService;->build(Ljava/lang/String;Ljava/lang/String;IIZ)Landroid/app/Notification;

    move-result-object v1

    const/4 v2, 0x7

    invoke-virtual {v0, v2, v1}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    return-void
.end method


# virtual methods
.method synthetic lambda$onStartCommand$0$ru-stalker-cop-DownloadService(Ljava/lang/String;)V
    .locals 0

    .line 177
    invoke-direct {p0, p1}, Lru/stalker/cop/DownloadService;->finish(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onStartCommand$1$ru-stalker-cop-DownloadService(Ljava/lang/String;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/SharedPreferences;)V
    .locals 8

    .line 111
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const/4 v2, 0x2

    new-array v2, v2, [J

    const/4 v3, 0x0

    aput-wide v0, v2, v3

    const/4 v0, 0x1

    const-wide/16 v4, 0x0

    aput-wide v4, v2, v0

    move-object v1, p3

    move-object p3, p5

    .line 112
    new-instance p5, Lru/stalker/cop/DownloadService$2;

    invoke-direct {p5, p0, v2}, Lru/stalker/cop/DownloadService$2;-><init>(Lru/stalker/cop/DownloadService;[J)V

    .line 130
    const-string v2, ","

    const/4 v6, 0x0

    if-eqz p1, :cond_3

    .line 131
    :try_start_0
    new-instance p3, Ljava/util/ArrayList;

    invoke-direct {p3}, Ljava/util/ArrayList;-><init>()V

    .line 132
    invoke-virtual {p1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length p4, p1

    move p6, v3

    :goto_0
    if-ge p6, p4, :cond_1

    aget-object v1, p1, p6

    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_0

    invoke-interface {p3, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 p6, p6, 0x1

    goto :goto_0

    .line 133
    :cond_1
    iget-object p1, p0, Lru/stalker/cop/DownloadService;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-static {p2, p3, p5, p1}, Lru/stalker/cop/MpMaps;->job(Ljava/io/File;Ljava/util/List;Lru/stalker/cop/GameDownload$Listener;Ljava/util/concurrent/atomic/AtomicBoolean;)Lru/stalker/cop/ModDownload;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/cop/DownloadService;->modDownload:Lru/stalker/cop/ModDownload;

    .line 134
    iget-object p1, p0, Lru/stalker/cop/DownloadService;->modDownload:Lru/stalker/cop/ModDownload;

    invoke-virtual {p1}, Lru/stalker/cop/ModDownload;->run()V

    .line 135
    sget-object p1, Lru/stalker/cop/DownloadService;->state:Lru/stalker/cop/DownloadService$State;

    iput-boolean v0, p1, Lru/stalker/cop/DownloadService$State;->finished:Z

    .line 136
    invoke-interface {p3}, Ljava/util/List;->size()I

    move-result p2

    if-ne p2, v0, :cond_2

    invoke-interface {p3, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-static {p2}, Lru/stalker/cop/GameFiles;->dmMapName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    new-instance p3, Ljava/lang/StringBuilder;

    invoke-direct {p3}, Ljava/lang/StringBuilder;-><init>()V

    const-string p4, "\u041a\u0430\u0440\u0442\u0430 \u00ab"

    invoke-virtual {p3, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\u00bb \u0441\u043a\u0430\u0447\u0430\u043d\u0430"

    invoke-virtual {p3, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_1

    :cond_2
    const-string p2, "\u0421\u0435\u0442\u0435\u0432\u044b\u0435 \u043a\u0430\u0440\u0442\u044b \u0441\u043a\u0430\u0447\u0430\u043d\u044b"

    :goto_1
    iput-object p2, p1, Lru/stalker/cop/DownloadService$State;->status:Ljava/lang/String;

    goto/16 :goto_4

    :catchall_0
    move-exception v0

    move-object p1, v0

    goto/16 :goto_9

    :catch_0
    move-exception v0

    move-object p1, v0

    goto/16 :goto_5

    :cond_3
    if-eqz v1, :cond_9

    .line 139
    invoke-static {p0, p2}, Lru/stalker/cop/ModDownload;->fetch(Landroid/content/Context;Ljava/io/File;)Ljava/util/List;

    move-result-object p1

    invoke-interface {p1}, Ljava/util/List;->iterator()Ljava/util/Iterator;

    move-result-object p1

    move-object p3, v6

    :cond_4
    :goto_2
    invoke-interface {p1}, Ljava/util/Iterator;->hasNext()Z

    move-result p6

    if-eqz p6, :cond_5

    invoke-interface {p1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object p6

    check-cast p6, Lru/stalker/cop/ModDownload$Mod;

    iget-object v7, p6, Lru/stalker/cop/ModDownload$Mod;->id:Ljava/lang/String;

    invoke-virtual {v7, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_4

    move-object p3, p6

    goto :goto_2

    :cond_5
    if-eqz p3, :cond_8

    move-object p1, p4

    .line 141
    new-instance p4, Ljava/util/HashSet;

    invoke-direct {p4}, Ljava/util/HashSet;-><init>()V

    if-eqz p1, :cond_7

    .line 142
    invoke-virtual {p1, v2}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length p6, p1

    move v1, v3

    :goto_3
    if-ge v1, p6, :cond_7

    aget-object v2, p1, v1

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_6

    invoke-interface {p4, v2}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_6
    add-int/lit8 v1, v1, 0x1

    goto :goto_3

    .line 143
    :cond_7
    new-instance p1, Lru/stalker/cop/ModDownload;

    iget-object p6, p0, Lru/stalker/cop/DownloadService;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct/range {p1 .. p6}, Lru/stalker/cop/ModDownload;-><init>(Ljava/io/File;Lru/stalker/cop/ModDownload$Mod;Ljava/util/Set;Lru/stalker/cop/GameDownload$Listener;Ljava/util/concurrent/atomic/AtomicBoolean;)V

    iput-object p1, p0, Lru/stalker/cop/DownloadService;->modDownload:Lru/stalker/cop/ModDownload;

    .line 144
    iget-object p1, p0, Lru/stalker/cop/DownloadService;->modDownload:Lru/stalker/cop/ModDownload;

    invoke-virtual {p1}, Lru/stalker/cop/ModDownload;->run()V

    .line 145
    sget-object p1, Lru/stalker/cop/DownloadService;->state:Lru/stalker/cop/DownloadService$State;

    iput-boolean v0, p1, Lru/stalker/cop/DownloadService$State;->finished:Z

    .line 146
    iget-object p4, p3, Lru/stalker/cop/ModDownload$Mod;->title:Ljava/lang/String;

    new-instance p5, Ljava/lang/StringBuilder;

    invoke-direct {p5}, Ljava/lang/StringBuilder;-><init>()V

    const-string p6, "\u041c\u043e\u0434 \u00ab"

    invoke-virtual {p5, p6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p4, "\u00bb \u0443\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d"

    invoke-virtual {p5, p4}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p4

    iput-object p4, p1, Lru/stalker/cop/DownloadService$State;->status:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 148
    :try_start_1
    new-instance p1, Ljava/io/File;

    invoke-static {p2}, Lru/stalker/cop/GameFiles;->appdata(Ljava/io/File;)Ljava/io/File;

    move-result-object p2

    const-string p4, "shop"

    invoke-direct {p1, p2, p4}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    iget-object p2, p3, Lru/stalker/cop/ModDownload$Mod;->id:Ljava/lang/String;

    iget-object p3, p3, Lru/stalker/cop/ModDownload$Mod;->version:Ljava/lang/String;

    invoke-static {p0, p1, p2, p3}, Lru/stalker/cop/ModApi;->installed(Landroid/content/Context;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;)Lru/stalker/cop/ModApi$Stat;
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    goto :goto_4

    .line 140
    :cond_8
    :try_start_2
    new-instance p1, Lru/stalker/cop/GameDownload$Fatal;

    const-string p2, "\u041c\u043e\u0434\u0430 \u0431\u043e\u043b\u044c\u0448\u0435 \u043d\u0435\u0442 \u043d\u0430 \u0441\u0435\u0440\u0432\u0435\u0440\u0435."

    invoke-direct {p1, p2}, Lru/stalker/cop/GameDownload$Fatal;-><init>(Ljava/lang/String;)V

    throw p1

    .line 153
    :cond_9
    new-instance p1, Lru/stalker/cop/GameDownload;

    move-object p4, p6

    iget-object p6, p0, Lru/stalker/cop/DownloadService;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct/range {p1 .. p6}, Lru/stalker/cop/GameDownload;-><init>(Ljava/io/File;Ljava/lang/String;Landroid/content/SharedPreferences;Lru/stalker/cop/GameDownload$Listener;Ljava/util/concurrent/atomic/AtomicBoolean;)V

    iput-object p1, p0, Lru/stalker/cop/DownloadService;->download:Lru/stalker/cop/GameDownload;

    .line 154
    iget-object p1, p0, Lru/stalker/cop/DownloadService;->download:Lru/stalker/cop/GameDownload;

    invoke-virtual {p1}, Lru/stalker/cop/GameDownload;->run()V

    .line 155
    invoke-interface {p4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string p3, "game_dir"

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, p3, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 156
    sget-object p1, Lru/stalker/cop/DownloadService;->state:Lru/stalker/cop/DownloadService$State;

    iput-boolean v0, p1, Lru/stalker/cop/DownloadService$State;->finished:Z

    .line 157
    const-string p2, "\u0418\u0433\u0440\u0430 \u0437\u0430\u0433\u0440\u0443\u0436\u0435\u043d\u0430 \u2014 \u043c\u043e\u0436\u043d\u043e \u0438\u0433\u0440\u0430\u0442\u044c"

    iput-object p2, p1, Lru/stalker/cop/DownloadService$State;->status:Ljava/lang/String;

    .line 159
    :catch_1
    :goto_4
    sget-object p1, Lru/stalker/cop/DownloadService;->state:Lru/stalker/cop/DownloadService$State;

    iget-object p2, p1, Lru/stalker/cop/DownloadService$State;->status:Ljava/lang/String;
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 171
    iput-object v6, p0, Lru/stalker/cop/DownloadService;->download:Lru/stalker/cop/GameDownload;

    .line 172
    iput-object v6, p0, Lru/stalker/cop/DownloadService;->modDownload:Lru/stalker/cop/ModDownload;

    goto :goto_8

    .line 161
    :goto_5
    :try_start_3
    iget-object p2, p0, Lru/stalker/cop/DownloadService;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p2

    if-eqz p2, :cond_a

    .line 163
    sget-object p1, Lru/stalker/cop/DownloadService;->state:Lru/stalker/cop/DownloadService$State;

    const-string p2, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u043e\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u0430. \u00ab\u0421\u043a\u0430\u0447\u0430\u0442\u044c\u00bb \u043f\u0440\u043e\u0434\u043e\u043b\u0436\u0438\u0442 \u0441 \u0442\u043e\u0433\u043e \u0436\u0435 \u043c\u0435\u0441\u0442\u0430."

    iput-object p2, p1, Lru/stalker/cop/DownloadService$State;->status:Ljava/lang/String;

    move-object p2, v6

    goto :goto_7

    .line 166
    :cond_a
    sget-object p2, Lru/stalker/cop/DownloadService;->state:Lru/stalker/cop/DownloadService$State;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p3

    if-nez p3, :cond_b

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_6

    :cond_b
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    :goto_6
    iput-object p1, p2, Lru/stalker/cop/DownloadService$State;->error:Ljava/lang/String;

    .line 167
    const-string p1, ""

    iput-object p1, p2, Lru/stalker/cop/DownloadService$State;->status:Ljava/lang/String;

    .line 168
    iget-object p1, p2, Lru/stalker/cop/DownloadService$State;->error:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string p3, "\u041e\u0448\u0438\u0431\u043a\u0430: "

    invoke-virtual {p2, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    move-object p2, p1

    .line 171
    :goto_7
    iput-object v6, p0, Lru/stalker/cop/DownloadService;->download:Lru/stalker/cop/GameDownload;

    .line 172
    iput-object v6, p0, Lru/stalker/cop/DownloadService;->modDownload:Lru/stalker/cop/ModDownload;

    .line 173
    sget-object p1, Lru/stalker/cop/DownloadService;->state:Lru/stalker/cop/DownloadService$State;

    :goto_8
    iput-boolean v3, p1, Lru/stalker/cop/DownloadService$State;->running:Z

    .line 174
    iput-wide v4, p1, Lru/stalker/cop/DownloadService$State;->speed:J

    .line 177
    iget-object p1, p0, Lru/stalker/cop/DownloadService;->main:Landroid/os/Handler;

    new-instance p3, Lru/stalker/cop/DownloadService$$ExternalSyntheticLambda0;

    invoke-direct {p3, p0, p2}, Lru/stalker/cop/DownloadService$$ExternalSyntheticLambda0;-><init>(Lru/stalker/cop/DownloadService;Ljava/lang/String;)V

    invoke-virtual {p1, p3}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 171
    :goto_9
    iput-object v6, p0, Lru/stalker/cop/DownloadService;->download:Lru/stalker/cop/GameDownload;

    .line 172
    iput-object v6, p0, Lru/stalker/cop/DownloadService;->modDownload:Lru/stalker/cop/ModDownload;

    .line 173
    sget-object p2, Lru/stalker/cop/DownloadService;->state:Lru/stalker/cop/DownloadService$State;

    iput-boolean v3, p2, Lru/stalker/cop/DownloadService$State;->running:Z

    .line 174
    iput-wide v4, p2, Lru/stalker/cop/DownloadService$State;->speed:J

    .line 175
    throw p1
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public onDestroy()V
    .locals 2

    .line 198
    iget-object v0, p0, Lru/stalker/cop/DownloadService;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 199
    iget-object v0, p0, Lru/stalker/cop/DownloadService;->main:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/cop/DownloadService;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 200
    iget-object v0, p0, Lru/stalker/cop/DownloadService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/cop/DownloadService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V

    .line 201
    :cond_0
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 15

    move-object/from16 v0, p1

    const/4 v7, 0x0

    if-nez v0, :cond_0

    move-object v2, v7

    goto :goto_0

    .line 65
    :cond_0
    invoke-virtual {v0}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    .line 66
    :goto_0
    const-string v3, "ru.stalker.cop.download.STOP"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v8, 0x2

    const/4 v9, 0x1

    if-eqz v3, :cond_4

    .line 67
    iget-object v0, p0, Lru/stalker/cop/DownloadService;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v9}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 68
    iget-object v0, p0, Lru/stalker/cop/DownloadService;->download:Lru/stalker/cop/GameDownload;

    .line 69
    const-string v2, "download-abort"

    if-eqz v0, :cond_1

    new-instance v3, Ljava/lang/Thread;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lru/stalker/cop/DownloadService$$ExternalSyntheticLambda1;

    invoke-direct {v4, v0}, Lru/stalker/cop/DownloadService$$ExternalSyntheticLambda1;-><init>(Lru/stalker/cop/GameDownload;)V

    invoke-direct {v3, v4, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    .line 70
    :cond_1
    iget-object v0, p0, Lru/stalker/cop/DownloadService;->modDownload:Lru/stalker/cop/ModDownload;

    if-eqz v0, :cond_2

    .line 71
    new-instance v3, Ljava/lang/Thread;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lru/stalker/cop/DownloadService$$ExternalSyntheticLambda2;

    invoke-direct {v4, v0}, Lru/stalker/cop/DownloadService$$ExternalSyntheticLambda2;-><init>(Lru/stalker/cop/ModDownload;)V

    invoke-direct {v3, v4, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    .line 72
    :cond_2
    iget-object v0, p0, Lru/stalker/cop/DownloadService;->worker:Ljava/lang/Thread;

    if-nez v0, :cond_3

    invoke-virtual {p0}, Lru/stalker/cop/DownloadService;->stopSelf()V

    :cond_3
    return v8

    .line 75
    :cond_4
    const-string v3, "ru.stalker.cop.download.START"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_c

    iget-object v2, p0, Lru/stalker/cop/DownloadService;->worker:Ljava/lang/Thread;

    if-eqz v2, :cond_5

    goto/16 :goto_5

    .line 76
    :cond_5
    const-string v2, "link"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 77
    new-instance v11, Ljava/io/File;

    const-string v2, "dir"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v11, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 78
    const-string v2, "mod"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    .line 79
    const-string v2, "parts"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v13

    .line 80
    const-string v2, "maps"

    invoke-virtual {v0, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v14

    if-eqz v14, :cond_6

    .line 81
    const-string v0, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u0441\u0435\u0442\u0435\u0432\u044b\u0445 \u043a\u0430\u0440\u0442"

    goto :goto_1

    :cond_6
    if-eqz v12, :cond_7

    const-string v0, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u043c\u043e\u0434\u0430"

    goto :goto_1

    :cond_7
    const-string v0, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u0438\u0433\u0440\u044b"

    :goto_1
    iput-object v0, p0, Lru/stalker/cop/DownloadService;->title:Ljava/lang/String;

    .line 83
    invoke-direct {p0}, Lru/stalker/cop/DownloadService;->createChannel()V

    .line 84
    iget-object v2, p0, Lru/stalker/cop/DownloadService;->title:Ljava/lang/String;

    const/4 v5, 0x0

    const/4 v6, 0x1

    const-string v3, "\u041f\u043e\u0434\u0433\u043e\u0442\u043e\u0432\u043a\u0430\u2026"

    const/4 v4, 0x0

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lru/stalker/cop/DownloadService;->build(Ljava/lang/String;Ljava/lang/String;IIZ)Landroid/app/Notification;

    move-result-object v0

    .line 89
    :try_start_0
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1d

    const/4 v4, 0x7

    if-lt v2, v3, :cond_8

    invoke-virtual {p0, v4, v0, v9}, Lru/stalker/cop/DownloadService;->startForeground(ILandroid/app/Notification;I)V

    goto :goto_2

    .line 90
    :cond_8
    invoke-virtual {p0, v4, v0}, Lru/stalker/cop/DownloadService;->startForeground(ILandroid/app/Notification;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    .line 92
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

    .line 95
    :goto_2
    const-string v0, "power"

    invoke-virtual {p0, v0}, Lru/stalker/cop/DownloadService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    .line 96
    const-string v2, "stalker:download"

    invoke-virtual {v0, v9, v2}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/cop/DownloadService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    const-wide/32 v2, 0x1b77400

    .line 97
    invoke-virtual {v0, v2, v3}, Landroid/os/PowerManager$WakeLock;->acquire(J)V

    .line 99
    iget-object v0, p0, Lru/stalker/cop/DownloadService;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 100
    sget-object v0, Lru/stalker/cop/DownloadService;->state:Lru/stalker/cop/DownloadService$State;

    iput-boolean v9, v0, Lru/stalker/cop/DownloadService$State;->running:Z

    .line 101
    iput-boolean v2, v0, Lru/stalker/cop/DownloadService$State;->finished:Z

    .line 102
    iput-object v7, v0, Lru/stalker/cop/DownloadService$State;->error:Ljava/lang/String;

    if-eqz v14, :cond_9

    .line 103
    const-string v2, "\u041f\u043e\u043b\u0443\u0447\u0430\u044e \u0441\u043f\u0438\u0441\u043e\u043a \u043a\u0430\u0440\u0442\u2026"

    goto :goto_3

    :cond_9
    if-eqz v12, :cond_a

    const-string v2, "\u041f\u043e\u043b\u0443\u0447\u0430\u044e \u0441\u043f\u0438\u0441\u043e\u043a \u0444\u0430\u0439\u043b\u043e\u0432 \u043c\u043e\u0434\u0430\u2026"

    goto :goto_3

    :cond_a
    const-string v2, "\u041f\u0440\u043e\u0432\u0435\u0440\u044f\u044e \u0441\u0441\u044b\u043b\u043a\u0443\u2026"

    :goto_3
    iput-object v2, v0, Lru/stalker/cop/DownloadService$State;->status:Ljava/lang/String;

    if-eqz v14, :cond_b

    .line 104
    const-string v2, "mp"

    goto :goto_4

    :cond_b
    move-object v2, v12

    :goto_4
    iput-object v2, v0, Lru/stalker/cop/DownloadService$State;->mod:Ljava/lang/String;

    const-wide/16 v2, 0x0

    .line 105
    iput-wide v2, v0, Lru/stalker/cop/DownloadService$State;->speed:J

    iput-wide v2, v0, Lru/stalker/cop/DownloadService$State;->total:J

    iput-wide v2, v0, Lru/stalker/cop/DownloadService$State;->done:J

    .line 106
    const-string v2, ""

    iput-object v2, v0, Lru/stalker/cop/DownloadService$State;->file:Ljava/lang/String;

    .line 107
    const-string v0, "launcher_cop"

    const/4 v2, 0x4

    invoke-virtual {p0, v0, v2}, Lru/stalker/cop/DownloadService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v7

    .line 108
    iget-object v0, p0, Lru/stalker/cop/DownloadService;->main:Landroid/os/Handler;

    iget-object v2, p0, Lru/stalker/cop/DownloadService;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 110
    new-instance v9, Ljava/lang/Thread;

    new-instance v0, Lru/stalker/cop/DownloadService$$ExternalSyntheticLambda3;

    move-object v1, p0

    move-object v6, v10

    move-object v3, v11

    move-object v4, v12

    move-object v5, v13

    move-object v2, v14

    invoke-direct/range {v0 .. v7}, Lru/stalker/cop/DownloadService$$ExternalSyntheticLambda3;-><init>(Lru/stalker/cop/DownloadService;Ljava/lang/String;Ljava/io/File;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;Landroid/content/SharedPreferences;)V

    const-string v2, "game-download"

    invoke-direct {v9, v0, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object v9, p0, Lru/stalker/cop/DownloadService;->worker:Ljava/lang/Thread;

    .line 179
    invoke-virtual {v9}, Ljava/lang/Thread;->start()V

    :cond_c
    :goto_5
    return v8
.end method
