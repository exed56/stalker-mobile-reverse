.class public final Lru/stalker/anomaly/UpdateJobService;
.super Landroid/app/job/JobService;
.source "UpdateJobService.java"


# direct methods
.method public constructor <init>()V
    .locals 0

    .line 7
    invoke-direct {p0}, Landroid/app/job/JobService;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$onStartJob$0$ru-stalker-anomaly-UpdateJobService(Landroid/app/job/JobParameters;)V
    .locals 2

    .line 11
    invoke-virtual {p0}, Lru/stalker/anomaly/UpdateJobService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/anomaly/UpdateChecker;->fetch(Landroid/content/Context;)Lru/stalker/anomaly/UpdateChecker$Info;

    move-result-object v0

    if-eqz v0, :cond_0

    .line 12
    invoke-virtual {p0}, Lru/stalker/anomaly/UpdateJobService;->getApplicationContext()Landroid/content/Context;

    move-result-object v1

    invoke-static {v1, v0}, Lru/stalker/anomaly/UpdateChecker;->notifyIfNew(Landroid/content/Context;Lru/stalker/anomaly/UpdateChecker$Info;)V

    .line 13
    :cond_0
    invoke-virtual {p0}, Lru/stalker/anomaly/UpdateJobService;->getApplicationContext()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/hub/HubNews;->notifyPending(Landroid/content/Context;)V

    const/4 v0, 0x0

    .line 14
    invoke-virtual {p0, p1, v0}, Lru/stalker/anomaly/UpdateJobService;->jobFinished(Landroid/app/job/JobParameters;Z)V

    return-void
.end method

.method public onStartJob(Landroid/app/job/JobParameters;)Z
    .locals 2

    .line 10
    new-instance v0, Ljava/lang/Thread;

    new-instance v1, Lru/stalker/anomaly/UpdateJobService$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lru/stalker/anomaly/UpdateJobService$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/UpdateJobService;Landroid/app/job/JobParameters;)V

    const-string p1, "update-job"

    invoke-direct {v0, v1, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/Runnable;Ljava/lang/String;)V

    .line 15
    invoke-virtual {v0}, Ljava/lang/Thread;->start()V

    const/4 p1, 0x1

    return p1
.end method

.method public onStopJob(Landroid/app/job/JobParameters;)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method
