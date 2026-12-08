.class public final synthetic Lru/stalker/ns/LiveHud$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/ns/LiveHud;

.field public final synthetic f$1:Landroid/widget/EditText;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ns/LiveHud;Landroid/widget/EditText;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ns/LiveHud$$ExternalSyntheticLambda5;->f$0:Lru/stalker/ns/LiveHud;

    iput-object p2, p0, Lru/stalker/ns/LiveHud$$ExternalSyntheticLambda5;->f$1:Landroid/widget/EditText;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/ns/LiveHud$$ExternalSyntheticLambda5;->f$0:Lru/stalker/ns/LiveHud;

    iget-object v1, p0, Lru/stalker/ns/LiveHud$$ExternalSyntheticLambda5;->f$1:Landroid/widget/EditText;

    invoke-virtual {v0, v1}, Lru/stalker/ns/LiveHud;->lambda$openInput$6$ru-stalker-ns-LiveHud(Landroid/widget/EditText;)V

    return-void
.end method
