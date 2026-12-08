.class public final synthetic Lru/stalker/anomaly/LiveHud$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/LiveHud;

.field public final synthetic f$1:Landroid/widget/EditText;

.field public final synthetic f$2:I

.field public final synthetic f$3:I


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/LiveHud;Landroid/widget/EditText;II)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/LiveHud$$ExternalSyntheticLambda2;->f$0:Lru/stalker/anomaly/LiveHud;

    iput-object p2, p0, Lru/stalker/anomaly/LiveHud$$ExternalSyntheticLambda2;->f$1:Landroid/widget/EditText;

    iput p3, p0, Lru/stalker/anomaly/LiveHud$$ExternalSyntheticLambda2;->f$2:I

    iput p4, p0, Lru/stalker/anomaly/LiveHud$$ExternalSyntheticLambda2;->f$3:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/LiveHud$$ExternalSyntheticLambda2;->f$0:Lru/stalker/anomaly/LiveHud;

    iget-object v1, p0, Lru/stalker/anomaly/LiveHud$$ExternalSyntheticLambda2;->f$1:Landroid/widget/EditText;

    iget v2, p0, Lru/stalker/anomaly/LiveHud$$ExternalSyntheticLambda2;->f$2:I

    iget v3, p0, Lru/stalker/anomaly/LiveHud$$ExternalSyntheticLambda2;->f$3:I

    invoke-virtual {v0, v1, v2, v3}, Lru/stalker/anomaly/LiveHud;->lambda$openInput$2$ru-stalker-anomaly-LiveHud(Landroid/widget/EditText;II)V

    return-void
.end method
