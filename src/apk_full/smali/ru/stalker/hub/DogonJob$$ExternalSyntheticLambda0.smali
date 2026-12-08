.class public final synthetic Lru/stalker/hub/DogonJob$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/hub/DogonJob;

.field public final synthetic f$1:Landroid/os/PersistableBundle;

.field public final synthetic f$2:Landroid/app/job/JobParameters;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/hub/DogonJob;Landroid/os/PersistableBundle;Landroid/app/job/JobParameters;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/hub/DogonJob$$ExternalSyntheticLambda0;->f$0:Lru/stalker/hub/DogonJob;

    iput-object p2, p0, Lru/stalker/hub/DogonJob$$ExternalSyntheticLambda0;->f$1:Landroid/os/PersistableBundle;

    iput-object p3, p0, Lru/stalker/hub/DogonJob$$ExternalSyntheticLambda0;->f$2:Landroid/app/job/JobParameters;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/hub/DogonJob$$ExternalSyntheticLambda0;->f$0:Lru/stalker/hub/DogonJob;

    iget-object v1, p0, Lru/stalker/hub/DogonJob$$ExternalSyntheticLambda0;->f$1:Landroid/os/PersistableBundle;

    iget-object v2, p0, Lru/stalker/hub/DogonJob$$ExternalSyntheticLambda0;->f$2:Landroid/app/job/JobParameters;

    invoke-virtual {v0, v1, v2}, Lru/stalker/hub/DogonJob;->lambda$onStartJob$0$ru-stalker-hub-DogonJob(Landroid/os/PersistableBundle;Landroid/app/job/JobParameters;)V

    return-void
.end method
