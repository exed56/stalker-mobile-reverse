.class public Lru/stalker/cs/DownloadService;
.super Landroid/app/Service;
.source "DownloadService.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/cs/DownloadService$State;
    }
.end annotation


# static fields
.field static final ACTION_START:Ljava/lang/String; = "ru.stalker.cs.download.START"

.field static final ACTION_STOP:Ljava/lang/String; = "ru.stalker.cs.download.STOP"

.field private static final CHANNEL:Ljava/lang/String; = "download"

.field static final EXTRA_DIR:Ljava/lang/String; = "dir"

.field static final EXTRA_LINK:Ljava/lang/String; = "link"

.field static final EXTRA_MAPS:Ljava/lang/String; = "maps"

.field private static final NOTIFY_ID:I = 0x7

.field static final state:Lru/stalker/cs/DownloadService$State;


# instance fields
.field private volatile download:Lru/stalker/cs/GameDownload;

.field private final main:Landroid/os/Handler;

.field private volatile modDownload:Lru/stalker/cs/ModDownload;

.field private final stop:Ljava/util/concurrent/atomic/AtomicBoolean;

.field private final tick:Ljava/lang/Runnable;

.field private title:Ljava/lang/String;

.field private wakeLock:Landroid/os/PowerManager$WakeLock;

.field private worker:Ljava/lang/Thread;


# direct methods
.method static bridge synthetic -$$Nest$fgetmain(Lru/stalker/cs/DownloadService;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lru/stalker/cs/DownloadService;->main:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$mnotifyProgress(Lru/stalker/cs/DownloadService;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/cs/DownloadService;->notifyProgress()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 1

    .line 43
    new-instance v0, Lru/stalker/cs/DownloadService$State;

    invoke-direct {v0}, Lru/stalker/cs/DownloadService$State;-><init>()V

    sput-object v0, Lru/stalker/cs/DownloadService;->state:Lru/stalker/cs/DownloadService$State;

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 26
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    .line 45
    new-instance v0, Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-direct {v0}, Ljava/util/concurrent/atomic/AtomicBoolean;-><init>()V

    iput-object v0, p0, Lru/stalker/cs/DownloadService;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    .line 47
    const-string v0, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u0438\u0433\u0440\u044b"

    iput-object v0, p0, Lru/stalker/cs/DownloadService;->title:Ljava/lang/String;

    .line 51
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lru/stalker/cs/DownloadService;->main:Landroid/os/Handler;

    .line 52
    new-instance v0, Lru/stalker/cs/DownloadService$1;

    invoke-direct {v0, p0}, Lru/stalker/cs/DownloadService$1;-><init>(Lru/stalker/cs/DownloadService;)V

    iput-object v0, p0, Lru/stalker/cs/DownloadService;->tick:Ljava/lang/Runnable;

    return-void
.end method

.method private build(Ljava/lang/String;Ljava/lang/String;IIZ)Landroid/app/Notification;
    .locals 5

    .line 236
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lru/stalker/cs/LauncherActivity;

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

    .line 237
    invoke-static {p0, v4, v0, v1}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 238
    new-instance v1, Landroid/app/Notification$Builder;

    invoke-direct {v1, p0, v3}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    .line 239
    invoke-virtual {v1, p1}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 240
    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object p1

    new-instance v3, Landroid/app/Notification$BigTextStyle;

    invoke-direct {v3}, Landroid/app/Notification$BigTextStyle;-><init>()V

    .line 241
    invoke-virtual {v3, p2}, Landroid/app/Notification$BigTextStyle;->bigText(Ljava/lang/CharSequence;)Landroid/app/Notification$BigTextStyle;

    move-result-object p2

    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    move-result-object p1

    if-eqz p5, :cond_0

    const p2, 0x1080081

    goto :goto_0

    :cond_0
    const p2, 0x1080082

    .line 242
    :goto_0
    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 243
    invoke-virtual {p1, v0}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 244
    invoke-virtual {p1, p5}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object p1

    .line 245
    invoke-virtual {p1, v2}, Landroid/app/Notification$Builder;->setOnlyAlertOnce(Z)Landroid/app/Notification$Builder;

    move-result-object p1

    xor-int/lit8 p2, p5, 0x1

    .line 246
    invoke-virtual {p1, p2}, Landroid/app/Notification$Builder;->setAutoCancel(Z)Landroid/app/Notification$Builder;

    if-eqz p5, :cond_1

    if-lez p3, :cond_1

    .line 247
    invoke-virtual {v1, p3, p4, v4}, Landroid/app/Notification$Builder;->setProgress(IIZ)Landroid/app/Notification$Builder;

    goto :goto_1

    :cond_1
    if-eqz p5, :cond_2

    .line 248
    invoke-virtual {v1, v4, v4, v2}, Landroid/app/Notification$Builder;->setProgress(IIZ)Landroid/app/Notification$Builder;

    :cond_2
    :goto_1
    if-eqz p5, :cond_3

    .line 250
    new-instance p1, Landroid/content/Intent;

    const-class p2, Lru/stalker/cs/DownloadService;

    invoke-direct {p1, p0, p2}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string p2, "ru.stalker.cs.download.STOP"

    invoke-virtual {p1, p2}, Landroid/content/Intent;->setAction(Ljava/lang/String;)Landroid/content/Intent;

    move-result-object p1

    const/high16 p2, 0x4000000

    .line 251
    invoke-static {p0, v2, p1, p2}, Landroid/app/PendingIntent;->getService(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object p1

    .line 252
    new-instance p2, Landroid/app/Notification$Action$Builder;

    const/4 p3, 0x0

    const-string p4, "\u041e\u0441\u0442\u0430\u043d\u043e\u0432\u0438\u0442\u044c"

    invoke-direct {p2, p3, p4, p1}, Landroid/app/Notification$Action$Builder;-><init>(Landroid/graphics/drawable/Icon;Ljava/lang/CharSequence;Landroid/app/PendingIntent;)V

    invoke-virtual {p2}, Landroid/app/Notification$Action$Builder;->build()Landroid/app/Notification$Action;

    move-result-object p1

    invoke-virtual {v1, p1}, Landroid/app/Notification$Builder;->addAction(Landroid/app/Notification$Action;)Landroid/app/Notification$Builder;

    .line 254
    :cond_3
    invoke-virtual {v1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object p1

    return-object p1
.end method

.method private createChannel()V
    .locals 5

    .line 229
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Lru/stalker/cs/DownloadService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 230
    new-instance v1, Landroid/app/NotificationChannel;

    const-string v2, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u0438\u0433\u0440\u044b"

    const/4 v3, 0x2

    const-string v4, "download"

    invoke-direct {v1, v4, v2, v3}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    const/4 v2, 0x0

    .line 231
    invoke-virtual {v1, v2}, Landroid/app/NotificationChannel;->setShowBadge(Z)V

    .line 232
    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    return-void
.end method

.method static describe(Lru/stalker/cs/DownloadService$State;)Ljava/lang/String;
    .locals 11

    .line 205
    iget-wide v0, p0, Lru/stalker/cs/DownloadService$State;->done:J

    iget-wide v2, p0, Lru/stalker/cs/DownloadService$State;->total:J

    iget-wide v4, p0, Lru/stalker/cs/DownloadService$State;->speed:J

    .line 206
    iget-object p0, p0, Lru/stalker/cs/DownloadService$State;->file:Ljava/lang/String;

    .line 207
    new-instance v6, Ljava/lang/StringBuilder;

    invoke-direct {v6}, Ljava/lang/StringBuilder;-><init>()V

    .line 208
    const-string v7, "  \u00b7  "

    if-eqz p0, :cond_0

    invoke-virtual {p0}, Ljava/lang/String;->isEmpty()Z

    move-result v8

    if-nez v8, :cond_0

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v6, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 209
    :cond_0
    invoke-static {v0, v1}, Lru/stalker/cs/DownloadService;->gb(J)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-wide/16 v8, 0x0

    cmp-long p0, v2, v8

    if-lez p0, :cond_1

    .line 210
    const-string p0, " \u0438\u0437 "

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-static {v2, v3}, Lru/stalker/cs/DownloadService;->gb(J)Ljava/lang/String;

    move-result-object p0

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 211
    :cond_1
    const-string p0, " \u0413\u0411"

    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    cmp-long p0, v4, v8

    if-lez p0, :cond_4

    .line 213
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

    .line 215
    div-long/2addr v2, v4

    .line 216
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

    .line 217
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

    .line 216
    :goto_1
    invoke-virtual {v6, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    .line 220
    :cond_4
    invoke-virtual {v6}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    return-object p0
.end method

.method private finish(Ljava/lang/String;)V
    .locals 7

    .line 164
    iget-object v0, p0, Lru/stalker/cs/DownloadService;->main:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/cs/DownloadService;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 165
    iget-object v0, p0, Lru/stalker/cs/DownloadService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/cs/DownloadService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V

    :cond_0
    const/4 v0, 0x1

    .line 166
    invoke-virtual {p0, v0}, Lru/stalker/cs/DownloadService;->stopForeground(I)V

    if-eqz p1, :cond_1

    .line 169
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Lru/stalker/cs/DownloadService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    const/4 v5, 0x0

    const/4 v6, 0x0

    .line 170
    const-string v2, "S.T.A.L.K.E.R."

    const/4 v4, 0x0

    move-object v1, p0

    move-object v3, p1

    invoke-direct/range {v1 .. v6}, Lru/stalker/cs/DownloadService;->build(Ljava/lang/String;Ljava/lang/String;IIZ)Landroid/app/Notification;

    move-result-object p1

    const/16 v2, 0x8

    invoke-virtual {v0, v2, p1}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    goto :goto_0

    :cond_1
    move-object v1, p0

    :goto_0
    const/4 p1, 0x0

    .line 172
    iput-object p1, v1, Lru/stalker/cs/DownloadService;->worker:Ljava/lang/Thread;

    .line 173
    invoke-virtual {p0}, Lru/stalker/cs/DownloadService;->stopSelf()V

    return-void
.end method

.method private static gb(J)Ljava/lang/String;
    .locals 3

    .line 224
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

    .line 190
    sget-object v0, Lru/stalker/cs/DownloadService;->state:Lru/stalker/cs/DownloadService$State;

    iget-object v1, v0, Lru/stalker/cs/DownloadService$State;->status:Ljava/lang/String;

    .line 192
    iget-wide v2, v0, Lru/stalker/cs/DownloadService$State;->done:J

    iget-wide v4, v0, Lru/stalker/cs/DownloadService$State;->total:J

    const-wide/16 v6, 0x0

    cmp-long v6, v4, v6

    if-lez v6, :cond_0

    const-wide/16 v6, 0x3e8

    mul-long/2addr v2, v6

    .line 195
    div-long/2addr v2, v4

    invoke-static {v6, v7, v2, v3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide v1

    long-to-int v1, v1

    .line 196
    invoke-static {v0}, Lru/stalker/cs/DownloadService;->describe(Lru/stalker/cs/DownloadService$State;)Ljava/lang/String;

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

    .line 198
    :goto_0
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Lru/stalker/cs/DownloadService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 199
    iget-object v3, p0, Lru/stalker/cs/DownloadService;->title:Ljava/lang/String;

    const/4 v7, 0x1

    move-object v2, p0

    invoke-direct/range {v2 .. v7}, Lru/stalker/cs/DownloadService;->build(Ljava/lang/String;Ljava/lang/String;IIZ)Landroid/app/Notification;

    move-result-object v1

    const/4 v2, 0x7

    invoke-virtual {v0, v2, v1}, Landroid/app/NotificationManager;->notify(ILandroid/app/Notification;)V

    return-void
.end method


# virtual methods
.method synthetic lambda$onStartCommand$0$ru-stalker-cs-DownloadService(Ljava/lang/String;)V
    .locals 0

    .line 157
    invoke-direct {p0, p1}, Lru/stalker/cs/DownloadService;->finish(Ljava/lang/String;)V

    return-void
.end method

.method synthetic lambda$onStartCommand$1$ru-stalker-cs-DownloadService(Ljava/lang/String;Ljava/io/File;Ljava/lang/String;Landroid/content/SharedPreferences;)V
    .locals 12

    .line 106
    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v0

    const/4 v2, 0x2

    new-array v2, v2, [J

    const/4 v3, 0x0

    aput-wide v0, v2, v3

    const/4 v0, 0x1

    const-wide/16 v4, 0x0

    aput-wide v4, v2, v0

    .line 107
    new-instance v10, Lru/stalker/cs/DownloadService$2;

    invoke-direct {v10, p0, v2}, Lru/stalker/cs/DownloadService$2;-><init>(Lru/stalker/cs/DownloadService;[J)V

    const/4 v1, 0x0

    if-eqz p1, :cond_3

    .line 126
    :try_start_0
    new-instance v2, Ljava/util/ArrayList;

    invoke-direct {v2}, Ljava/util/ArrayList;-><init>()V

    .line 127
    const-string v6, ","

    invoke-virtual {p1, v6}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object p1

    array-length v6, p1

    move v7, v3

    :goto_0
    if-ge v7, v6, :cond_1

    aget-object v8, p1, v7

    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_0

    invoke-interface {v2, v8}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_0
    add-int/lit8 v7, v7, 0x1

    goto :goto_0

    .line 128
    :cond_1
    iget-object p1, p0, Lru/stalker/cs/DownloadService;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-static {p2, v2, v10, p1}, Lru/stalker/cs/MpMaps;->job(Ljava/io/File;Ljava/util/List;Lru/stalker/cs/GameDownload$Listener;Ljava/util/concurrent/atomic/AtomicBoolean;)Lru/stalker/cs/ModDownload;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/cs/DownloadService;->modDownload:Lru/stalker/cs/ModDownload;

    .line 129
    iget-object p1, p0, Lru/stalker/cs/DownloadService;->modDownload:Lru/stalker/cs/ModDownload;

    invoke-virtual {p1}, Lru/stalker/cs/ModDownload;->run()V

    .line 130
    sget-object p1, Lru/stalker/cs/DownloadService;->state:Lru/stalker/cs/DownloadService$State;

    iput-boolean v0, p1, Lru/stalker/cs/DownloadService$State;->finished:Z

    .line 131
    invoke-interface {v2}, Ljava/util/List;->size()I

    move-result p2

    if-ne p2, v0, :cond_2

    invoke-interface {v2, v3}, Ljava/util/List;->get(I)Ljava/lang/Object;

    move-result-object p2

    check-cast p2, Ljava/lang/String;

    invoke-static {p2}, Lru/stalker/cs/GameFiles;->dmMapName(Ljava/lang/String;)Ljava/lang/String;

    move-result-object p2

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    const-string v2, "\u041a\u0430\u0440\u0442\u0430 \u00ab"

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p2, "\u00bb \u0441\u043a\u0430\u0447\u0430\u043d\u0430"

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    goto :goto_1

    :cond_2
    const-string p2, "\u0421\u0435\u0442\u0435\u0432\u044b\u0435 \u043a\u0430\u0440\u0442\u044b \u0441\u043a\u0430\u0447\u0430\u043d\u044b"

    :goto_1
    iput-object p2, p1, Lru/stalker/cs/DownloadService$State;->status:Ljava/lang/String;

    goto :goto_2

    .line 133
    :cond_3
    new-instance v6, Lru/stalker/cs/GameDownload;

    iget-object v11, p0, Lru/stalker/cs/DownloadService;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    move-object v7, p2

    move-object v8, p3

    move-object/from16 v9, p4

    invoke-direct/range {v6 .. v11}, Lru/stalker/cs/GameDownload;-><init>(Ljava/io/File;Ljava/lang/String;Landroid/content/SharedPreferences;Lru/stalker/cs/GameDownload$Listener;Ljava/util/concurrent/atomic/AtomicBoolean;)V

    iput-object v6, p0, Lru/stalker/cs/DownloadService;->download:Lru/stalker/cs/GameDownload;

    .line 134
    iget-object p1, p0, Lru/stalker/cs/DownloadService;->download:Lru/stalker/cs/GameDownload;

    invoke-virtual {p1}, Lru/stalker/cs/GameDownload;->run()V

    .line 135
    invoke-interface/range {p4 .. p4}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v2, "game_dir"

    invoke-virtual {p2}, Ljava/io/File;->getAbsolutePath()Ljava/lang/String;

    move-result-object p2

    invoke-interface {p1, v2, p2}, Landroid/content/SharedPreferences$Editor;->putString(Ljava/lang/String;Ljava/lang/String;)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 136
    sget-object p1, Lru/stalker/cs/DownloadService;->state:Lru/stalker/cs/DownloadService$State;

    iput-boolean v0, p1, Lru/stalker/cs/DownloadService$State;->finished:Z

    .line 137
    const-string p2, "\u0418\u0433\u0440\u0430 \u0437\u0430\u0433\u0440\u0443\u0436\u0435\u043d\u0430 \u2014 \u043c\u043e\u0436\u043d\u043e \u0438\u0433\u0440\u0430\u0442\u044c"

    iput-object p2, p1, Lru/stalker/cs/DownloadService$State;->status:Ljava/lang/String;

    .line 139
    :goto_2
    sget-object p1, Lru/stalker/cs/DownloadService;->state:Lru/stalker/cs/DownloadService$State;

    iget-object p2, p1, Lru/stalker/cs/DownloadService$State;->status:Ljava/lang/String;
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 151
    iput-object v1, p0, Lru/stalker/cs/DownloadService;->download:Lru/stalker/cs/GameDownload;

    .line 152
    iput-object v1, p0, Lru/stalker/cs/DownloadService;->modDownload:Lru/stalker/cs/ModDownload;

    goto :goto_5

    :catchall_0
    move-exception v0

    move-object p1, v0

    goto :goto_6

    :catch_0
    move-exception v0

    move-object p1, v0

    .line 141
    :try_start_1
    iget-object p2, p0, Lru/stalker/cs/DownloadService;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {p2}, Ljava/util/concurrent/atomic/AtomicBoolean;->get()Z

    move-result p2

    if-eqz p2, :cond_4

    .line 143
    sget-object p1, Lru/stalker/cs/DownloadService;->state:Lru/stalker/cs/DownloadService$State;

    const-string p2, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u043e\u0441\u0442\u0430\u043d\u043e\u0432\u043b\u0435\u043d\u0430. \u00ab\u0421\u043a\u0430\u0447\u0430\u0442\u044c\u00bb \u043f\u0440\u043e\u0434\u043e\u043b\u0436\u0438\u0442 \u0441 \u0442\u043e\u0433\u043e \u0436\u0435 \u043c\u0435\u0441\u0442\u0430."

    iput-object p2, p1, Lru/stalker/cs/DownloadService$State;->status:Ljava/lang/String;

    move-object p2, v1

    goto :goto_4

    .line 146
    :cond_4
    sget-object p2, Lru/stalker/cs/DownloadService;->state:Lru/stalker/cs/DownloadService$State;

    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_5

    invoke-virtual {p1}, Ljava/lang/Exception;->toString()Ljava/lang/String;

    move-result-object p1

    goto :goto_3

    :cond_5
    invoke-virtual {p1}, Ljava/lang/Exception;->getMessage()Ljava/lang/String;

    move-result-object p1

    :goto_3
    iput-object p1, p2, Lru/stalker/cs/DownloadService$State;->error:Ljava/lang/String;

    .line 147
    const-string p1, ""

    iput-object p1, p2, Lru/stalker/cs/DownloadService$State;->status:Ljava/lang/String;

    .line 148
    iget-object p1, p2, Lru/stalker/cs/DownloadService$State;->error:Ljava/lang/String;

    new-instance p2, Ljava/lang/StringBuilder;

    invoke-direct {p2}, Ljava/lang/StringBuilder;-><init>()V

    const-string v0, "\u041e\u0448\u0438\u0431\u043a\u0430: "

    invoke-virtual {p2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    move-object p2, p1

    .line 151
    :goto_4
    iput-object v1, p0, Lru/stalker/cs/DownloadService;->download:Lru/stalker/cs/GameDownload;

    .line 152
    iput-object v1, p0, Lru/stalker/cs/DownloadService;->modDownload:Lru/stalker/cs/ModDownload;

    .line 153
    sget-object p1, Lru/stalker/cs/DownloadService;->state:Lru/stalker/cs/DownloadService$State;

    :goto_5
    iput-boolean v3, p1, Lru/stalker/cs/DownloadService$State;->running:Z

    .line 154
    iput-wide v4, p1, Lru/stalker/cs/DownloadService$State;->speed:J

    .line 157
    iget-object p1, p0, Lru/stalker/cs/DownloadService;->main:Landroid/os/Handler;

    new-instance v0, Lru/stalker/cs/DownloadService$$ExternalSyntheticLambda3;

    invoke-direct {v0, p0, p2}, Lru/stalker/cs/DownloadService$$ExternalSyntheticLambda3;-><init>(Lru/stalker/cs/DownloadService;Ljava/lang/String;)V

    invoke-virtual {p1, v0}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 151
    :goto_6
    iput-object v1, p0, Lru/stalker/cs/DownloadService;->download:Lru/stalker/cs/GameDownload;

    .line 152
    iput-object v1, p0, Lru/stalker/cs/DownloadService;->modDownload:Lru/stalker/cs/ModDownload;

    .line 153
    sget-object p2, Lru/stalker/cs/DownloadService;->state:Lru/stalker/cs/DownloadService$State;

    iput-boolean v3, p2, Lru/stalker/cs/DownloadService$State;->running:Z

    .line 154
    iput-wide v4, p2, Lru/stalker/cs/DownloadService$State;->speed:J

    .line 155
    throw p1
.end method

.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public onDestroy()V
    .locals 2

    .line 178
    iget-object v0, p0, Lru/stalker/cs/DownloadService;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v1, 0x1

    invoke-virtual {v0, v1}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 179
    iget-object v0, p0, Lru/stalker/cs/DownloadService;->main:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/cs/DownloadService;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 180
    iget-object v0, p0, Lru/stalker/cs/DownloadService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/cs/DownloadService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V

    .line 181
    :cond_0
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 13

    const/4 v7, 0x0

    if-nez p1, :cond_0

    move-object v2, v7

    goto :goto_0

    .line 62
    :cond_0
    invoke-virtual {p1}, Landroid/content/Intent;->getAction()Ljava/lang/String;

    move-result-object v2

    .line 63
    :goto_0
    const-string v3, "ru.stalker.cs.download.STOP"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v3

    const/4 v8, 0x2

    const/4 v9, 0x1

    if-eqz v3, :cond_4

    .line 64
    iget-object v0, p0, Lru/stalker/cs/DownloadService;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    invoke-virtual {v0, v9}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 65
    iget-object v0, p0, Lru/stalker/cs/DownloadService;->download:Lru/stalker/cs/GameDownload;

    .line 66
    const-string v2, "download-abort"

    if-eqz v0, :cond_1

    new-instance v3, Ljava/lang/Thread;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lru/stalker/cs/DownloadService$$ExternalSyntheticLambda0;

    invoke-direct {v4, v0}, Lru/stalker/cs/DownloadService$$ExternalSyntheticLambda0;-><init>(Lru/stalker/cs/GameDownload;)V

    invoke-direct {v3, v4, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    .line 67
    :cond_1
    iget-object v0, p0, Lru/stalker/cs/DownloadService;->modDownload:Lru/stalker/cs/ModDownload;

    if-eqz v0, :cond_2

    .line 68
    new-instance v3, Ljava/lang/Thread;

    invoke-static {v0}, Ljava/util/Objects;->requireNonNull(Ljava/lang/Object;)Ljava/lang/Object;

    new-instance v4, Lru/stalker/cs/DownloadService$$ExternalSyntheticLambda1;

    invoke-direct {v4, v0}, Lru/stalker/cs/DownloadService$$ExternalSyntheticLambda1;-><init>(Lru/stalker/cs/ModDownload;)V

    invoke-direct {v3, v4, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    invoke-virtual {v3}, Ljava/lang/Thread;->start()V

    .line 69
    :cond_2
    iget-object v0, p0, Lru/stalker/cs/DownloadService;->worker:Ljava/lang/Thread;

    if-nez v0, :cond_3

    invoke-virtual {p0}, Lru/stalker/cs/DownloadService;->stopSelf()V

    :cond_3
    return v8

    .line 72
    :cond_4
    const-string v3, "ru.stalker.cs.download.START"

    invoke-virtual {v3, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v2

    if-eqz v2, :cond_a

    iget-object v2, p0, Lru/stalker/cs/DownloadService;->worker:Ljava/lang/Thread;

    if-eqz v2, :cond_5

    goto/16 :goto_4

    .line 73
    :cond_5
    const-string v2, "link"

    invoke-virtual {p1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v10

    .line 74
    new-instance v11, Ljava/io/File;

    const-string v2, "dir"

    invoke-virtual {p1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    invoke-direct {v11, v2}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    .line 76
    invoke-direct {p0}, Lru/stalker/cs/DownloadService;->createChannel()V

    .line 77
    const-string v2, "maps"

    invoke-virtual {p1, v2}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v12

    if-eqz v12, :cond_6

    .line 78
    const-string v0, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u0441\u0435\u0442\u0435\u0432\u044b\u0445 \u043a\u0430\u0440\u0442"

    goto :goto_1

    :cond_6
    const-string v0, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u0438\u0433\u0440\u044b"

    :goto_1
    move-object v2, v0

    iput-object v2, p0, Lru/stalker/cs/DownloadService;->title:Ljava/lang/String;

    const/4 v5, 0x0

    const/4 v6, 0x1

    .line 79
    const-string v3, "\u041f\u043e\u0434\u0433\u043e\u0442\u043e\u0432\u043a\u0430\u2026"

    const/4 v4, 0x0

    move-object v1, p0

    invoke-direct/range {v1 .. v6}, Lru/stalker/cs/DownloadService;->build(Ljava/lang/String;Ljava/lang/String;IIZ)Landroid/app/Notification;

    move-result-object v0

    .line 84
    :try_start_0
    sget v2, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v3, 0x1d

    const/4 v4, 0x7

    if-lt v2, v3, :cond_7

    invoke-virtual {p0, v4, v0, v9}, Lru/stalker/cs/DownloadService;->startForeground(ILandroid/app/Notification;I)V

    goto :goto_2

    .line 85
    :cond_7
    invoke-virtual {p0, v4, v0}, Lru/stalker/cs/DownloadService;->startForeground(ILandroid/app/Notification;)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    move-exception v0

    .line 87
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

    .line 90
    :goto_2
    const-string v0, "power"

    invoke-virtual {p0, v0}, Lru/stalker/cs/DownloadService;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    .line 91
    const-string v2, "stalker:download"

    invoke-virtual {v0, v9, v2}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/cs/DownloadService;->wakeLock:Landroid/os/PowerManager$WakeLock;

    const-wide/32 v2, 0x1b77400

    .line 92
    invoke-virtual {v0, v2, v3}, Landroid/os/PowerManager$WakeLock;->acquire(J)V

    .line 94
    iget-object v0, p0, Lru/stalker/cs/DownloadService;->stop:Ljava/util/concurrent/atomic/AtomicBoolean;

    const/4 v2, 0x0

    invoke-virtual {v0, v2}, Ljava/util/concurrent/atomic/AtomicBoolean;->set(Z)V

    .line 95
    sget-object v0, Lru/stalker/cs/DownloadService;->state:Lru/stalker/cs/DownloadService$State;

    iput-boolean v9, v0, Lru/stalker/cs/DownloadService$State;->running:Z

    .line 96
    iput-boolean v2, v0, Lru/stalker/cs/DownloadService$State;->finished:Z

    .line 97
    iput-object v7, v0, Lru/stalker/cs/DownloadService$State;->error:Ljava/lang/String;

    if-eqz v12, :cond_8

    .line 98
    const-string v2, "\u041f\u043e\u043b\u0443\u0447\u0430\u044e \u0441\u043f\u0438\u0441\u043e\u043a \u043a\u0430\u0440\u0442\u2026"

    goto :goto_3

    :cond_8
    const-string v2, "\u041f\u0440\u043e\u0432\u0435\u0440\u044f\u044e \u0441\u0441\u044b\u043b\u043a\u0443\u2026"

    :goto_3
    iput-object v2, v0, Lru/stalker/cs/DownloadService$State;->status:Ljava/lang/String;

    if-eqz v12, :cond_9

    .line 99
    const-string v7, "mp"

    :cond_9
    iput-object v7, v0, Lru/stalker/cs/DownloadService$State;->mod:Ljava/lang/String;

    const-wide/16 v2, 0x0

    .line 100
    iput-wide v2, v0, Lru/stalker/cs/DownloadService$State;->speed:J

    iput-wide v2, v0, Lru/stalker/cs/DownloadService$State;->total:J

    iput-wide v2, v0, Lru/stalker/cs/DownloadService$State;->done:J

    .line 101
    const-string v2, ""

    iput-object v2, v0, Lru/stalker/cs/DownloadService$State;->file:Ljava/lang/String;

    .line 102
    const-string v0, "launcher_cs"

    const/4 v2, 0x4

    invoke-virtual {p0, v0, v2}, Lru/stalker/cs/DownloadService;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object v5

    .line 103
    iget-object v0, p0, Lru/stalker/cs/DownloadService;->main:Landroid/os/Handler;

    iget-object v2, p0, Lru/stalker/cs/DownloadService;->tick:Ljava/lang/Runnable;

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 105
    new-instance v6, Ljava/lang/Thread;

    new-instance v0, Lru/stalker/cs/DownloadService$$ExternalSyntheticLambda2;

    move-object v1, p0

    move-object v4, v10

    move-object v3, v11

    move-object v2, v12

    invoke-direct/range {v0 .. v5}, Lru/stalker/cs/DownloadService$$ExternalSyntheticLambda2;-><init>(Lru/stalker/cs/DownloadService;Ljava/lang/String;Ljava/io/File;Ljava/lang/String;Landroid/content/SharedPreferences;)V

    const-string v2, "game-download"

    invoke-direct {v6, v0, v2}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    iput-object v6, p0, Lru/stalker/cs/DownloadService;->worker:Ljava/lang/Thread;

    .line 159
    invoke-virtual {v6}, Ljava/lang/Thread;->start()V

    :cond_a
    :goto_4
    return v8
.end method
