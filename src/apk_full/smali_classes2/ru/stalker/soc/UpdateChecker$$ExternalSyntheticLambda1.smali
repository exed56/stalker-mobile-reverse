.class public final synthetic Lru/stalker/soc/UpdateChecker$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Ljava/lang/String;

.field public final synthetic f$1:Landroid/content/Context;

.field public final synthetic f$2:Lru/stalker/soc/UpdateChecker$Info;

.field public final synthetic f$3:Landroid/app/DownloadManager;

.field public final synthetic f$4:J

.field public final synthetic f$5:I

.field public final synthetic f$6:Ljava/util/List;

.field public final synthetic f$7:I


# direct methods
.method public synthetic constructor <init>(Ljava/lang/String;Landroid/content/Context;Lru/stalker/soc/UpdateChecker$Info;Landroid/app/DownloadManager;JILjava/util/List;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/UpdateChecker$$ExternalSyntheticLambda1;->f$0:Ljava/lang/String;

    iput-object p2, p0, Lru/stalker/soc/UpdateChecker$$ExternalSyntheticLambda1;->f$1:Landroid/content/Context;

    iput-object p3, p0, Lru/stalker/soc/UpdateChecker$$ExternalSyntheticLambda1;->f$2:Lru/stalker/soc/UpdateChecker$Info;

    iput-object p4, p0, Lru/stalker/soc/UpdateChecker$$ExternalSyntheticLambda1;->f$3:Landroid/app/DownloadManager;

    iput-wide p5, p0, Lru/stalker/soc/UpdateChecker$$ExternalSyntheticLambda1;->f$4:J

    iput p7, p0, Lru/stalker/soc/UpdateChecker$$ExternalSyntheticLambda1;->f$5:I

    iput-object p8, p0, Lru/stalker/soc/UpdateChecker$$ExternalSyntheticLambda1;->f$6:Ljava/util/List;

    iput p9, p0, Lru/stalker/soc/UpdateChecker$$ExternalSyntheticLambda1;->f$7:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 9

    .line 0
    iget-object v0, p0, Lru/stalker/soc/UpdateChecker$$ExternalSyntheticLambda1;->f$0:Ljava/lang/String;

    iget-object v1, p0, Lru/stalker/soc/UpdateChecker$$ExternalSyntheticLambda1;->f$1:Landroid/content/Context;

    iget-object v2, p0, Lru/stalker/soc/UpdateChecker$$ExternalSyntheticLambda1;->f$2:Lru/stalker/soc/UpdateChecker$Info;

    iget-object v3, p0, Lru/stalker/soc/UpdateChecker$$ExternalSyntheticLambda1;->f$3:Landroid/app/DownloadManager;

    iget-wide v4, p0, Lru/stalker/soc/UpdateChecker$$ExternalSyntheticLambda1;->f$4:J

    iget v6, p0, Lru/stalker/soc/UpdateChecker$$ExternalSyntheticLambda1;->f$5:I

    iget-object v7, p0, Lru/stalker/soc/UpdateChecker$$ExternalSyntheticLambda1;->f$6:Ljava/util/List;

    iget v8, p0, Lru/stalker/soc/UpdateChecker$$ExternalSyntheticLambda1;->f$7:I

    invoke-static/range {v0 .. v8}, Lru/stalker/soc/UpdateChecker;->lambda$watchApk$0(Ljava/lang/String;Landroid/content/Context;Lru/stalker/soc/UpdateChecker$Info;Landroid/app/DownloadManager;JILjava/util/List;I)V

    return-void
.end method
