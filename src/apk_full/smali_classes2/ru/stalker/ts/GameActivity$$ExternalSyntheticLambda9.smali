.class public final synthetic Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/ts/GameActivity;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Z

.field public final synthetic f$5:Ljava/io/File;

.field public final synthetic f$6:Lru/stalker/ts/CoopTunnel;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ts/GameActivity;Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/io/File;Lru/stalker/ts/CoopTunnel;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda9;->f$0:Lru/stalker/ts/GameActivity;

    iput-object p2, p0, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda9;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda9;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda9;->f$3:Ljava/lang/String;

    iput-boolean p5, p0, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda9;->f$4:Z

    iput-object p6, p0, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda9;->f$5:Ljava/io/File;

    iput-object p7, p0, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda9;->f$6:Lru/stalker/ts/CoopTunnel;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    .line 0
    iget-object v0, p0, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda9;->f$0:Lru/stalker/ts/GameActivity;

    iget-object v1, p0, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda9;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda9;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda9;->f$3:Ljava/lang/String;

    iget-boolean v4, p0, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda9;->f$4:Z

    iget-object v5, p0, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda9;->f$5:Ljava/io/File;

    iget-object v6, p0, Lru/stalker/ts/GameActivity$$ExternalSyntheticLambda9;->f$6:Lru/stalker/ts/CoopTunnel;

    invoke-virtual/range {v0 .. v6}, Lru/stalker/ts/GameActivity;->lambda$startCoop$17$ru-stalker-ts-GameActivity(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ZLjava/io/File;Lru/stalker/ts/CoopTunnel;)V

    return-void
.end method
