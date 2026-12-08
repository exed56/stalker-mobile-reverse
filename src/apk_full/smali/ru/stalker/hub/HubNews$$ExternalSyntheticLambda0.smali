.class public final synthetic Lru/stalker/hub/HubNews$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/hub/Markup$Link;


# instance fields
.field public final synthetic f$0:Landroid/app/Dialog;

.field public final synthetic f$1:Lru/stalker/hub/HubNews$Item;

.field public final synthetic f$2:Lru/stalker/hub/HubNews$Actions;


# direct methods
.method public synthetic constructor <init>(Landroid/app/Dialog;Lru/stalker/hub/HubNews$Item;Lru/stalker/hub/HubNews$Actions;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/hub/HubNews$$ExternalSyntheticLambda0;->f$0:Landroid/app/Dialog;

    iput-object p2, p0, Lru/stalker/hub/HubNews$$ExternalSyntheticLambda0;->f$1:Lru/stalker/hub/HubNews$Item;

    iput-object p3, p0, Lru/stalker/hub/HubNews$$ExternalSyntheticLambda0;->f$2:Lru/stalker/hub/HubNews$Actions;

    return-void
.end method


# virtual methods
.method public final open(Ljava/lang/String;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/hub/HubNews$$ExternalSyntheticLambda0;->f$0:Landroid/app/Dialog;

    iget-object v1, p0, Lru/stalker/hub/HubNews$$ExternalSyntheticLambda0;->f$1:Lru/stalker/hub/HubNews$Item;

    iget-object v2, p0, Lru/stalker/hub/HubNews$$ExternalSyntheticLambda0;->f$2:Lru/stalker/hub/HubNews$Actions;

    invoke-static {v0, v1, v2, p1}, Lru/stalker/hub/HubNews;->lambda$show$3(Landroid/app/Dialog;Lru/stalker/hub/HubNews$Item;Lru/stalker/hub/HubNews$Actions;Ljava/lang/String;)V

    return-void
.end method
