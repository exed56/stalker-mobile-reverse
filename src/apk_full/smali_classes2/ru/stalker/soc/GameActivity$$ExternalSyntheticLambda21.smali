.class public final synthetic Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda21;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/GameActivity;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Z

.field public final synthetic f$5:Ljava/io/File;

.field public final synthetic f$6:Lru/stalker/soc/CoopTunnel;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/GameActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/io/File;Lru/stalker/soc/CoopTunnel;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda21;->f$0:Lru/stalker/soc/GameActivity;

    iput-object p2, p0, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda21;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda21;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda21;->f$3:Ljava/lang/String;

    iput-boolean p5, p0, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda21;->f$4:Z

    iput-object p6, p0, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda21;->f$5:Ljava/io/File;

    iput-object p7, p0, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda21;->f$6:Lru/stalker/soc/CoopTunnel;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    .line 0
    iget-object v0, p0, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda21;->f$0:Lru/stalker/soc/GameActivity;

    iget-object v1, p0, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda21;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda21;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda21;->f$3:Ljava/lang/String;

    iget-boolean v4, p0, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda21;->f$4:Z

    iget-object v5, p0, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda21;->f$5:Ljava/io/File;

    iget-object v6, p0, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda21;->f$6:Lru/stalker/soc/CoopTunnel;

    invoke-virtual/range {v0 .. v6}, Lru/stalker/soc/GameActivity;->lambda$startCoop$17$ru-stalker-soc-GameActivity(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/io/File;Lru/stalker/soc/CoopTunnel;)V

    return-void
.end method
