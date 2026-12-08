.class public Lru/stalker/hub/P2pJob;
.super Landroid/app/job/JobService;
.source "P2pJob.java"


# static fields
.field static final ID:I = 0x1e15

.field private static final RUN_MS:J = 0x83d60L


# instance fields
.field private current:Landroid/app/job/JobParameters;

.field private final main:Landroid/os/Handler;


# direct methods
.method public static synthetic $r8$lambda$VBBC1WwFmt_7ADu8-_yJMS9s8Vo(Lru/stalker/hub/P2pJob;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/hub/P2pJob;->finish()V

    return-void
.end method

.method public constructor <init>()V
    .locals 2

    .line 18
    invoke-direct {p0}, Landroid/app/job/JobService;-><init>()V

    .line 21
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lru/stalker/hub/P2pJob;->main:Landroid/os/Handler;

    return-void
.end method

.method private finish()V
    .locals 3

    .line 67
    iget-object v0, p0, Lru/stalker/hub/P2pJob;->current:Landroid/app/job/JobParameters;

    if-nez v0, :cond_0

    return-void

    :cond_0
    const/4 v1, 0x0

    .line 69
    iput-object v1, p0, Lru/stalker/hub/P2pJob;->current:Landroid/app/job/JobParameters;

    .line 70
    iget-object v2, p0, Lru/stalker/hub/P2pJob;->main:Landroid/os/Handler;

    invoke-virtual {v2, v1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 71
    invoke-static {}, Lru/stalker/hub/P2p;->jobStop()V

    const/4 v1, 0x0

    .line 72
    invoke-virtual {p0, v0, v1}, Lru/stalker/hub/P2pJob;->jobFinished(Landroid/app/job/JobParameters;Z)V

    return-void
.end method

.method static schedule(Landroid/content/Context;)V
    .locals 9

    .line 26
    const-string v0, "job: "

    const-string v1, "StalkerP2p"

    const-string v2, "jobscheduler"

    invoke-virtual {p0, v2}, Landroid/content/Context;->getSystemService(Ljava/lang/String;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/app/job/JobScheduler;

    if-nez v2, :cond_0

    goto/16 :goto_2

    .line 28
    :cond_0
    const-string v3, "p2p_seed"

    invoke-static {p0, v3}, Lru/stalker/hub/P2p;->on(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v3

    const/4 v4, 0x1

    if-eqz v3, :cond_1

    const-string v3, "p2p_bg"

    invoke-static {p0, v3}, Lru/stalker/hub/P2p;->on(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v3

    if-eqz v3, :cond_1

    invoke-static {p0}, Lru/stalker/hub/P2p;->anyInstalled(Landroid/content/Context;)Z

    move-result v3

    if-eqz v3, :cond_1

    move v3, v4

    goto :goto_0

    :cond_1
    const/4 v3, 0x0

    .line 29
    :goto_0
    const-string v5, "p2p_mobile"

    invoke-static {p0, v5}, Lru/stalker/hub/P2p;->on(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v5

    if-eqz v5, :cond_2

    move v5, v4

    goto :goto_1

    :cond_2
    const/4 v5, 0x2

    :goto_1
    const/16 v6, 0x1e15

    .line 33
    :try_start_0
    invoke-virtual {v2, v6}, Landroid/app/job/JobScheduler;->getPendingJob(I)Landroid/app/job/JobInfo;

    move-result-object v7

    if-nez v3, :cond_3

    if-eqz v7, :cond_5

    .line 35
    invoke-virtual {v2, v6}, Landroid/app/job/JobScheduler;->cancel(I)V
    :try_end_0
    .catch Ljava/lang/RuntimeException; {:try_start_0 .. :try_end_0} :catch_1

    return-void

    :cond_3
    if-eqz v7, :cond_4

    .line 42
    invoke-virtual {v7}, Landroid/app/job/JobInfo;->getNetworkType()I

    move-result v3

    if-ne v3, v5, :cond_4

    invoke-virtual {v7}, Landroid/app/job/JobInfo;->isRequireCharging()Z

    move-result v3

    if-eqz v3, :cond_4

    goto :goto_2

    .line 43
    :cond_4
    new-instance v3, Landroid/app/job/JobInfo$Builder;

    new-instance v7, Landroid/content/ComponentName;

    const-class v8, Lru/stalker/hub/P2pJob;

    invoke-direct {v7, p0, v8}, Landroid/content/ComponentName;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-direct {v3, v6, v7}, Landroid/app/job/JobInfo$Builder;-><init>(ILandroid/content/ComponentName;)V

    const-wide/32 v6, 0xdbba0

    .line 44
    invoke-virtual {v3, v6, v7}, Landroid/app/job/JobInfo$Builder;->setPeriodic(J)Landroid/app/job/JobInfo$Builder;

    move-result-object p0

    .line 45
    invoke-virtual {p0, v4}, Landroid/app/job/JobInfo$Builder;->setRequiresCharging(Z)Landroid/app/job/JobInfo$Builder;

    move-result-object p0

    .line 46
    invoke-virtual {p0, v5}, Landroid/app/job/JobInfo$Builder;->setRequiredNetworkType(I)Landroid/app/job/JobInfo$Builder;

    move-result-object p0

    .line 47
    invoke-virtual {p0, v4}, Landroid/app/job/JobInfo$Builder;->setPersisted(Z)Landroid/app/job/JobInfo$Builder;

    move-result-object p0

    .line 48
    invoke-virtual {p0}, Landroid/app/job/JobInfo$Builder;->build()Landroid/app/job/JobInfo;

    move-result-object p0

    .line 50
    :try_start_1
    invoke-virtual {v2, p0}, Landroid/app/job/JobScheduler;->schedule(Landroid/app/job/JobInfo;)I
    :try_end_1
    .catch Ljava/lang/RuntimeException; {:try_start_1 .. :try_end_1} :catch_0

    return-void

    :catch_0
    move-exception p0

    .line 52
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    :cond_5
    :goto_2
    return-void

    :catch_1
    move-exception p0

    .line 39
    invoke-static {p0}, Ljava/lang/String;->valueOf(Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p0

    invoke-static {v1, p0}, Landroid/util/Log;->w(Ljava/lang/String;Ljava/lang/String;)I

    return-void
.end method


# virtual methods
.method synthetic lambda$onStartJob$0$ru-stalker-hub-P2pJob()V
    .locals 2

    .line 60
    iget-object v0, p0, Lru/stalker/hub/P2pJob;->main:Landroid/os/Handler;

    new-instance v1, Lru/stalker/hub/P2pJob$$ExternalSyntheticLambda1;

    invoke-direct {v1, p0}, Lru/stalker/hub/P2pJob$$ExternalSyntheticLambda1;-><init>(Lru/stalker/hub/P2pJob;)V

    invoke-virtual {v0, v1}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onStartJob(Landroid/app/job/JobParameters;)Z
    .locals 3

    .line 58
    invoke-static {}, Lru/stalker/hub/P2p;->ready()Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "p2p_seed"

    invoke-static {p0, v0}, Lru/stalker/hub/P2p;->on(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-eqz v0, :cond_1

    const-string v0, "p2p_bg"

    invoke-static {p0, v0}, Lru/stalker/hub/P2p;->on(Landroid/content/Context;Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_0

    goto :goto_0

    .line 59
    :cond_0
    iput-object p1, p0, Lru/stalker/hub/P2pJob;->current:Landroid/app/job/JobParameters;

    .line 60
    new-instance p1, Lru/stalker/hub/P2pJob$$ExternalSyntheticLambda0;

    invoke-direct {p1, p0}, Lru/stalker/hub/P2pJob$$ExternalSyntheticLambda0;-><init>(Lru/stalker/hub/P2pJob;)V

    .line 61
    invoke-static {p1}, Lru/stalker/hub/P2p;->jobStart(Ljava/lang/Runnable;)V

    .line 62
    iget-object p1, p0, Lru/stalker/hub/P2pJob;->main:Landroid/os/Handler;

    new-instance v0, Lru/stalker/hub/P2pJob$$ExternalSyntheticLambda1;

    invoke-direct {v0, p0}, Lru/stalker/hub/P2pJob$$ExternalSyntheticLambda1;-><init>(Lru/stalker/hub/P2pJob;)V

    const-wide/32 v1, 0x83d60

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    const/4 p1, 0x1

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x0

    return p1
.end method

.method public onStopJob(Landroid/app/job/JobParameters;)Z
    .locals 1

    const/4 p1, 0x0

    .line 77
    iput-object p1, p0, Lru/stalker/hub/P2pJob;->current:Landroid/app/job/JobParameters;

    .line 78
    iget-object v0, p0, Lru/stalker/hub/P2pJob;->main:Landroid/os/Handler;

    invoke-virtual {v0, p1}, Landroid/os/Handler;->removeCallbacksAndMessages(Ljava/lang/Object;)V

    .line 79
    invoke-static {}, Lru/stalker/hub/P2p;->jobStop()V

    const/4 p1, 0x0

    return p1
.end method
