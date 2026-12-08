.class public final synthetic Lru/stalker/anomaly/LiveHud$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/LiveHud;

.field public final synthetic f$1:I

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Ljava/lang/String;

.field public final synthetic f$5:I

.field public final synthetic f$6:I


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/LiveHud;ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/LiveHud$$ExternalSyntheticLambda1;->f$0:Lru/stalker/anomaly/LiveHud;

    iput p2, p0, Lru/stalker/anomaly/LiveHud$$ExternalSyntheticLambda1;->f$1:I

    iput-object p3, p0, Lru/stalker/anomaly/LiveHud$$ExternalSyntheticLambda1;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lru/stalker/anomaly/LiveHud$$ExternalSyntheticLambda1;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lru/stalker/anomaly/LiveHud$$ExternalSyntheticLambda1;->f$4:Ljava/lang/String;

    iput p6, p0, Lru/stalker/anomaly/LiveHud$$ExternalSyntheticLambda1;->f$5:I

    iput p7, p0, Lru/stalker/anomaly/LiveHud$$ExternalSyntheticLambda1;->f$6:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/LiveHud$$ExternalSyntheticLambda1;->f$0:Lru/stalker/anomaly/LiveHud;

    iget v1, p0, Lru/stalker/anomaly/LiveHud$$ExternalSyntheticLambda1;->f$1:I

    iget-object v2, p0, Lru/stalker/anomaly/LiveHud$$ExternalSyntheticLambda1;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lru/stalker/anomaly/LiveHud$$ExternalSyntheticLambda1;->f$3:Ljava/lang/String;

    iget-object v4, p0, Lru/stalker/anomaly/LiveHud$$ExternalSyntheticLambda1;->f$4:Ljava/lang/String;

    iget v5, p0, Lru/stalker/anomaly/LiveHud$$ExternalSyntheticLambda1;->f$5:I

    iget v6, p0, Lru/stalker/anomaly/LiveHud$$ExternalSyntheticLambda1;->f$6:I

    invoke-virtual/range {v0 .. v6}, Lru/stalker/anomaly/LiveHud;->lambda$ask$1$ru-stalker-anomaly-LiveHud(ILjava/lang/String;Ljava/lang/String;Ljava/lang/String;II)V

    return-void
.end method
