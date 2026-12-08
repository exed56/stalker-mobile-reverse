.class public final synthetic Lru/stalker/soc/UpdateChecker$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Landroid/content/Context;

.field public final synthetic f$1:J

.field public final synthetic f$2:Lru/stalker/soc/UpdateChecker$Info;

.field public final synthetic f$3:Landroid/os/Handler;

.field public final synthetic f$4:I

.field public final synthetic f$5:Ljava/util/List;

.field public final synthetic f$6:I


# direct methods
.method public synthetic constructor <init>(Landroid/content/Context;JLru/stalker/soc/UpdateChecker$Info;Landroid/os/Handler;ILjava/util/List;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/UpdateChecker$$ExternalSyntheticLambda3;->f$0:Landroid/content/Context;

    iput-wide p2, p0, Lru/stalker/soc/UpdateChecker$$ExternalSyntheticLambda3;->f$1:J

    iput-object p4, p0, Lru/stalker/soc/UpdateChecker$$ExternalSyntheticLambda3;->f$2:Lru/stalker/soc/UpdateChecker$Info;

    iput-object p5, p0, Lru/stalker/soc/UpdateChecker$$ExternalSyntheticLambda3;->f$3:Landroid/os/Handler;

    iput p6, p0, Lru/stalker/soc/UpdateChecker$$ExternalSyntheticLambda3;->f$4:I

    iput-object p7, p0, Lru/stalker/soc/UpdateChecker$$ExternalSyntheticLambda3;->f$5:Ljava/util/List;

    iput p8, p0, Lru/stalker/soc/UpdateChecker$$ExternalSyntheticLambda3;->f$6:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 8

    .line 0
    iget-object v0, p0, Lru/stalker/soc/UpdateChecker$$ExternalSyntheticLambda3;->f$0:Landroid/content/Context;

    iget-wide v1, p0, Lru/stalker/soc/UpdateChecker$$ExternalSyntheticLambda3;->f$1:J

    iget-object v3, p0, Lru/stalker/soc/UpdateChecker$$ExternalSyntheticLambda3;->f$2:Lru/stalker/soc/UpdateChecker$Info;

    iget-object v4, p0, Lru/stalker/soc/UpdateChecker$$ExternalSyntheticLambda3;->f$3:Landroid/os/Handler;

    iget v5, p0, Lru/stalker/soc/UpdateChecker$$ExternalSyntheticLambda3;->f$4:I

    iget-object v6, p0, Lru/stalker/soc/UpdateChecker$$ExternalSyntheticLambda3;->f$5:Ljava/util/List;

    iget v7, p0, Lru/stalker/soc/UpdateChecker$$ExternalSyntheticLambda3;->f$6:I

    invoke-static/range {v0 .. v7}, Lru/stalker/soc/UpdateChecker;->lambda$watchApk$1(Landroid/content/Context;JLru/stalker/soc/UpdateChecker$Info;Landroid/os/Handler;ILjava/util/List;I)V

    return-void
.end method
