.class public final synthetic Lru/stalker/anomaly/CoopLog$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/io/File;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Landroid/content/Context;


# direct methods
.method public synthetic constructor <init>(Ljava/io/File;ZLandroid/content/Context;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/CoopLog$$ExternalSyntheticLambda0;->f$0:Ljava/io/File;

    iput-boolean p2, p0, Lru/stalker/anomaly/CoopLog$$ExternalSyntheticLambda0;->f$1:Z

    iput-object p3, p0, Lru/stalker/anomaly/CoopLog$$ExternalSyntheticLambda0;->f$2:Landroid/content/Context;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/CoopLog$$ExternalSyntheticLambda0;->f$0:Ljava/io/File;

    iget-boolean v1, p0, Lru/stalker/anomaly/CoopLog$$ExternalSyntheticLambda0;->f$1:Z

    iget-object v2, p0, Lru/stalker/anomaly/CoopLog$$ExternalSyntheticLambda0;->f$2:Landroid/content/Context;

    invoke-static {v0, v1, v2}, Lru/stalker/anomaly/CoopLog;->lambda$recover$6(Ljava/io/File;ZLandroid/content/Context;)V

    return-void
.end method
