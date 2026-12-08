.class public final synthetic Lru/stalker/hub/HubNews$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Landroid/app/Dialog;

.field public final synthetic f$1:Lru/stalker/hub/HubNews$Button;

.field public final synthetic f$2:Lru/stalker/hub/HubNews$Item;

.field public final synthetic f$3:Lru/stalker/hub/HubNews$Actions;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Dialog;Lru/stalker/hub/HubNews$Button;Lru/stalker/hub/HubNews$Item;Lru/stalker/hub/HubNews$Actions;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/hub/HubNews$$ExternalSyntheticLambda1;->f$0:Landroid/app/Dialog;

    iput-object p2, p0, Lru/stalker/hub/HubNews$$ExternalSyntheticLambda1;->f$1:Lru/stalker/hub/HubNews$Button;

    iput-object p3, p0, Lru/stalker/hub/HubNews$$ExternalSyntheticLambda1;->f$2:Lru/stalker/hub/HubNews$Item;

    iput-object p4, p0, Lru/stalker/hub/HubNews$$ExternalSyntheticLambda1;->f$3:Lru/stalker/hub/HubNews$Actions;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/hub/HubNews$$ExternalSyntheticLambda1;->f$0:Landroid/app/Dialog;

    iget-object v1, p0, Lru/stalker/hub/HubNews$$ExternalSyntheticLambda1;->f$1:Lru/stalker/hub/HubNews$Button;

    iget-object v2, p0, Lru/stalker/hub/HubNews$$ExternalSyntheticLambda1;->f$2:Lru/stalker/hub/HubNews$Item;

    iget-object v3, p0, Lru/stalker/hub/HubNews$$ExternalSyntheticLambda1;->f$3:Lru/stalker/hub/HubNews$Actions;

    invoke-static {v0, v1, v2, v3, p1}, Lru/stalker/hub/HubNews;->lambda$show$4(Landroid/app/Dialog;Lru/stalker/hub/HubNews$Button;Lru/stalker/hub/HubNews$Item;Lru/stalker/hub/HubNews$Actions;Landroid/view/View;)V

    return-void
.end method
