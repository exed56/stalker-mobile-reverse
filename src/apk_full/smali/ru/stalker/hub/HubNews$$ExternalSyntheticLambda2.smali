.class public final synthetic Lru/stalker/hub/HubNews$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/hub/HubNews$Item;

.field public final synthetic f$1:Landroid/app/Dialog;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/hub/HubNews$Item;Landroid/app/Dialog;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/hub/HubNews$$ExternalSyntheticLambda2;->f$0:Lru/stalker/hub/HubNews$Item;

    iput-object p2, p0, Lru/stalker/hub/HubNews$$ExternalSyntheticLambda2;->f$1:Landroid/app/Dialog;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/hub/HubNews$$ExternalSyntheticLambda2;->f$0:Lru/stalker/hub/HubNews$Item;

    iget-object v1, p0, Lru/stalker/hub/HubNews$$ExternalSyntheticLambda2;->f$1:Landroid/app/Dialog;

    invoke-static {v0, v1, p1}, Lru/stalker/hub/HubNews;->lambda$show$5(Lru/stalker/hub/HubNews$Item;Landroid/app/Dialog;Landroid/view/View;)V

    return-void
.end method
