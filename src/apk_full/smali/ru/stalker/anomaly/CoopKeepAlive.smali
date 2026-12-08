.class public final Lru/stalker/anomaly/CoopKeepAlive;
.super Landroid/app/Service;
.source "CoopKeepAlive.java"


# static fields
.field private static final CHANNEL:Ljava/lang/String; = "coop"

.field private static final NOTIFY_ID:I = 0x1195


# instance fields
.field private wakeLock:Landroid/os/PowerManager$WakeLock;


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 20
    invoke-direct {p0}, Landroid/app/Service;-><init>()V

    return-void
.end method

.method static start(Landroid/content/Context;Z)V
    .locals 2

    .line 27
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lru/stalker/anomaly/CoopKeepAlive;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const-string v1, "host"

    invoke-virtual {v0, v1, p1}, Landroid/content/Intent;->putExtra(Ljava/lang/String;Z)Landroid/content/Intent;

    move-result-object p1

    .line 28
    invoke-virtual {p0, p1}, Landroid/content/Context;->startForegroundService(Landroid/content/Intent;)Landroid/content/ComponentName;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-void

    :catchall_0
    move-exception p0

    .line 31
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance p1, Ljava/lang/StringBuilder;

    const-string v0, "\u0441\u043b\u0443\u0436\u0431\u0430 \u043e\u0442\u0440\u044f\u0434\u0430 \u043d\u0435 \u0437\u0430\u043f\u0443\u0441\u0442\u0438\u043b\u0430\u0441\u044c: "

    invoke-direct {p1, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p1, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Lru/stalker/anomaly/CoopLog;->ev(Ljava/lang/String;)V

    return-void
.end method

.method static stop(Landroid/content/Context;)V
    .locals 2

    .line 37
    :try_start_0
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lru/stalker/anomaly/CoopKeepAlive;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {p0, v0}, Landroid/content/Context;->stopService(Landroid/content/Intent;)Z
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    return-void
.end method


# virtual methods
.method public onBind(Landroid/content/Intent;)Landroid/os/IBinder;
    .locals 0

    const/4 p1, 0x0

    return-object p1
.end method

.method public onDestroy()V
    .locals 1

    .line 80
    iget-object v0, p0, Lru/stalker/anomaly/CoopKeepAlive;->wakeLock:Landroid/os/PowerManager$WakeLock;

    if-eqz v0, :cond_0

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->isHeld()Z

    move-result v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/anomaly/CoopKeepAlive;->wakeLock:Landroid/os/PowerManager$WakeLock;

    invoke-virtual {v0}, Landroid/os/PowerManager$WakeLock;->release()V

    .line 81
    :cond_0
    invoke-super {p0}, Landroid/app/Service;->onDestroy()V

    return-void
.end method

.method public onStartCommand(Landroid/content/Intent;II)I
    .locals 6

    const/4 p2, 0x1

    const/4 p3, 0x0

    if-eqz p1, :cond_0

    .line 42
    const-string v0, "host"

    invoke-virtual {p1, v0, p3}, Landroid/content/Intent;->getBooleanExtra(Ljava/lang/String;Z)Z

    move-result p1

    if-eqz p1, :cond_0

    move p1, p2

    goto :goto_0

    :cond_0
    move p1, p3

    .line 44
    :goto_0
    const-string v0, "notification"

    invoke-virtual {p0, v0}, Lru/stalker/anomaly/CoopKeepAlive;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/app/NotificationManager;

    .line 45
    new-instance v1, Landroid/app/NotificationChannel;

    const-string v2, "coop"

    const-string v3, "\u041e\u0442\u0440\u044f\u0434 \u0432 \u0417\u043e\u043d\u0435"

    const/4 v4, 0x2

    invoke-direct {v1, v2, v3, v4}, Landroid/app/NotificationChannel;-><init>(Ljava/lang/String;Ljava/lang/CharSequence;I)V

    .line 46
    invoke-virtual {v1, p3}, Landroid/app/NotificationChannel;->setShowBadge(Z)V

    .line 47
    invoke-virtual {v0, v1}, Landroid/app/NotificationManager;->createNotificationChannel(Landroid/app/NotificationChannel;)V

    .line 49
    new-instance v0, Landroid/content/Intent;

    const-class v1, Lru/stalker/anomaly/GameActivity;

    invoke-direct {v0, p0, v1}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    const/high16 v1, 0x30000000

    invoke-virtual {v0, v1}, Landroid/content/Intent;->addFlags(I)Landroid/content/Intent;

    move-result-object v0

    const/high16 v1, 0xc000000

    .line 50
    invoke-static {p0, p3, v0, v1}, Landroid/app/PendingIntent;->getActivity(Landroid/content/Context;ILandroid/content/Intent;I)Landroid/app/PendingIntent;

    move-result-object v0

    .line 51
    new-instance v1, Landroid/app/Notification$Builder;

    invoke-direct {v1, p0, v2}, Landroid/app/Notification$Builder;-><init>(Landroid/content/Context;Ljava/lang/String;)V

    if-eqz p1, :cond_1

    .line 52
    const-string v2, "\u0412\u044b \u043a\u043e\u043c\u0430\u043d\u0434\u0438\u0440: \u043f\u043e\u043a\u0430 \u0438\u0433\u0440\u0430 \u0441\u0432\u0451\u0440\u043d\u0443\u0442\u0430, \u043c\u0438\u0440 \u043e\u0442\u0440\u044f\u0434\u0430 \u043d\u0430 \u043f\u0430\u0443\u0437\u0435. \u0412\u0435\u0440\u043d\u0438\u0442\u0435\u0441\u044c, \u0447\u0442\u043e\u0431\u044b \u043f\u0440\u043e\u0434\u043e\u043b\u0436\u0438\u0442\u044c."

    goto :goto_1

    .line 53
    :cond_1
    const-string v2, "\u0421\u0432\u044f\u0437\u044c \u0441 \u043a\u043e\u043c\u0430\u043d\u0434\u0438\u0440\u043e\u043c \u0434\u0435\u0440\u0436\u0438\u0442\u0441\u044f. \u0412\u0435\u0440\u043d\u0438\u0442\u0435\u0441\u044c \u0432 \u0438\u0433\u0440\u0443, \u0447\u0442\u043e\u0431\u044b \u043f\u0440\u043e\u0434\u043e\u043b\u0436\u0438\u0442\u044c."

    .line 54
    :goto_1
    invoke-virtual {v1, v3}, Landroid/app/Notification$Builder;->setContentTitle(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v3

    .line 55
    invoke-virtual {v3, v2}, Landroid/app/Notification$Builder;->setContentText(Ljava/lang/CharSequence;)Landroid/app/Notification$Builder;

    move-result-object v3

    new-instance v5, Landroid/app/Notification$BigTextStyle;

    invoke-direct {v5}, Landroid/app/Notification$BigTextStyle;-><init>()V

    .line 56
    invoke-virtual {v5, v2}, Landroid/app/Notification$BigTextStyle;->bigText(Ljava/lang/CharSequence;)Landroid/app/Notification$BigTextStyle;

    move-result-object v2

    invoke-virtual {v3, v2}, Landroid/app/Notification$Builder;->setStyle(Landroid/app/Notification$Style;)Landroid/app/Notification$Builder;

    move-result-object v2

    const v3, 0x1080088

    .line 57
    invoke-virtual {v2, v3}, Landroid/app/Notification$Builder;->setSmallIcon(I)Landroid/app/Notification$Builder;

    move-result-object v2

    .line 58
    invoke-virtual {v2, p2}, Landroid/app/Notification$Builder;->setOngoing(Z)Landroid/app/Notification$Builder;

    move-result-object v2

    .line 59
    invoke-virtual {v2, v0}, Landroid/app/Notification$Builder;->setContentIntent(Landroid/app/PendingIntent;)Landroid/app/Notification$Builder;

    .line 60
    invoke-virtual {v1}, Landroid/app/Notification$Builder;->build()Landroid/app/Notification;

    move-result-object v0

    .line 62
    :try_start_0
    sget v1, Landroid/os/Build$VERSION;->SDK_INT:I

    const/16 v2, 0x1d

    const/16 v3, 0x1195

    if-lt v1, v2, :cond_2

    invoke-virtual {p0, v3, v0, p2}, Lru/stalker/anomaly/CoopKeepAlive;->startForeground(ILandroid/app/Notification;I)V

    goto :goto_2

    .line 63
    :cond_2
    invoke-virtual {p0, v3, v0}, Lru/stalker/anomaly/CoopKeepAlive;->startForeground(ILandroid/app/Notification;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 69
    :goto_2
    iget-object v0, p0, Lru/stalker/anomaly/CoopKeepAlive;->wakeLock:Landroid/os/PowerManager$WakeLock;

    if-nez v0, :cond_3

    .line 70
    const-string v0, "power"

    invoke-virtual {p0, v0}, Lru/stalker/anomaly/CoopKeepAlive;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Landroid/os/PowerManager;

    .line 71
    const-string v1, "stalker:coop"

    invoke-virtual {v0, p2, v1}, Landroid/os/PowerManager;->newWakeLock(ILjava/lang/String;)Landroid/os/PowerManager$WakeLock;

    move-result-object p2

    iput-object p2, p0, Lru/stalker/anomaly/CoopKeepAlive;->wakeLock:Landroid/os/PowerManager$WakeLock;

    .line 72
    invoke-virtual {p2, p3}, Landroid/os/PowerManager$WakeLock;->setReferenceCounted(Z)V

    .line 73
    iget-object p2, p0, Lru/stalker/anomaly/CoopKeepAlive;->wakeLock:Landroid/os/PowerManager$WakeLock;

    const-wide/32 v0, 0xa4cb80

    invoke-virtual {p2, v0, v1}, Landroid/os/PowerManager$WakeLock;->acquire(J)V

    :cond_3
    if-eqz p1, :cond_4

    .line 75
    const-string p1, "\u043a\u043e\u043c\u0430\u043d\u0434\u0438\u0440"

    goto :goto_3

    :cond_4
    const-string p1, "\u0431\u043e\u0435\u0446"

    :goto_3
    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "\u0441\u043b\u0443\u0436\u0431\u0430 \u043e\u0442\u0440\u044f\u0434\u0430 \u0437\u0430\u043f\u0443\u0449\u0435\u043d\u0430 ("

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, ")"

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/anomaly/CoopLog;->ev(Ljava/lang/String;)V

    return v4

    :catchall_0
    move-exception p1

    .line 65
    invoke-static {p1}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    new-instance p2, Ljava/lang/StringBuilder;

    const-string p3, "\u0441\u043b\u0443\u0436\u0431\u0430 \u043e\u0442\u0440\u044f\u0434\u0430: startForeground \u043d\u0435 \u0443\u0434\u0430\u043b\u0441\u044f: "

    invoke-direct {p2, p3}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {p2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {p2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {p1}, Lru/stalker/anomaly/CoopLog;->ev(Ljava/lang/String;)V

    .line 66
    invoke-virtual {p0}, Lru/stalker/anomaly/CoopKeepAlive;->stopSelf()V

    return v4
.end method
