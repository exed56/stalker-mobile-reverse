.class public final synthetic Lru/stalker/anomaly/UpdateJobService$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/UpdateJobService;

.field public final synthetic f$1:Landroid/app/job/JobParameters;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/UpdateJobService;Landroid/app/job/JobParameters;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/UpdateJobService$$ExternalSyntheticLambda0;->f$0:Lru/stalker/anomaly/UpdateJobService;

    iput-object p2, p0, Lru/stalker/anomaly/UpdateJobService$$ExternalSyntheticLambda0;->f$1:Landroid/app/job/JobParameters;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/UpdateJobService$$ExternalSyntheticLambda0;->f$0:Lru/stalker/anomaly/UpdateJobService;

    iget-object v1, p0, Lru/stalker/anomaly/UpdateJobService$$ExternalSyntheticLambda0;->f$1:Landroid/app/job/JobParameters;

    invoke-virtual {v0, v1}, Lru/stalker/anomaly/UpdateJobService;->lambda$onStartJob$0$ru-stalker-anomaly-UpdateJobService(Landroid/app/job/JobParameters;)V

    return-void
.end method
