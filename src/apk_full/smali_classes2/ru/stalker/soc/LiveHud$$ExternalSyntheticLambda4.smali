.class public final synthetic Lru/stalker/soc/LiveHud$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/LiveHud;

.field public final synthetic f$1:Landroid/widget/EditText;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/LiveHud;Landroid/widget/EditText;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/LiveHud$$ExternalSyntheticLambda4;->f$0:Lru/stalker/soc/LiveHud;

    iput-object p2, p0, Lru/stalker/soc/LiveHud$$ExternalSyntheticLambda4;->f$1:Landroid/widget/EditText;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/soc/LiveHud$$ExternalSyntheticLambda4;->f$0:Lru/stalker/soc/LiveHud;

    iget-object v1, p0, Lru/stalker/soc/LiveHud$$ExternalSyntheticLambda4;->f$1:Landroid/widget/EditText;

    invoke-virtual {v0, v1}, Lru/stalker/soc/LiveHud;->lambda$openInput$6$ru-stalker-soc-LiveHud(Landroid/widget/EditText;)V

    return-void
.end method
