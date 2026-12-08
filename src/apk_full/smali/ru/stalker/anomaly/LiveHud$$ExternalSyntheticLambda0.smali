.class public final synthetic Lru/stalker/anomaly/LiveHud$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/LiveHud;

.field public final synthetic f$1:I

.field public final synthetic f$2:I

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:[Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/LiveHud;IILjava/lang/String;[Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/LiveHud$$ExternalSyntheticLambda0;->f$0:Lru/stalker/anomaly/LiveHud;

    iput p2, p0, Lru/stalker/anomaly/LiveHud$$ExternalSyntheticLambda0;->f$1:I

    iput p3, p0, Lru/stalker/anomaly/LiveHud$$ExternalSyntheticLambda0;->f$2:I

    iput-object p4, p0, Lru/stalker/anomaly/LiveHud$$ExternalSyntheticLambda0;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lru/stalker/anomaly/LiveHud$$ExternalSyntheticLambda0;->f$4:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/LiveHud$$ExternalSyntheticLambda0;->f$0:Lru/stalker/anomaly/LiveHud;

    iget v1, p0, Lru/stalker/anomaly/LiveHud$$ExternalSyntheticLambda0;->f$1:I

    iget v2, p0, Lru/stalker/anomaly/LiveHud$$ExternalSyntheticLambda0;->f$2:I

    iget-object v3, p0, Lru/stalker/anomaly/LiveHud$$ExternalSyntheticLambda0;->f$3:Ljava/lang/String;

    iget-object v4, p0, Lru/stalker/anomaly/LiveHud$$ExternalSyntheticLambda0;->f$4:[Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3, v4}, Lru/stalker/anomaly/LiveHud;->lambda$ask$0$ru-stalker-anomaly-LiveHud(IILjava/lang/String;[Ljava/lang/String;)V

    return-void
.end method
