.class public final synthetic Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/hub/HubActivity;

.field public final synthetic f$1:Landroid/widget/TextView;

.field public final synthetic f$2:J

.field public final synthetic f$3:J

.field public final synthetic f$4:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/hub/HubActivity;Landroid/widget/TextView;JJLandroid/widget/TextView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda1;->f$0:Lru/stalker/hub/HubActivity;

    iput-object p2, p0, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda1;->f$1:Landroid/widget/TextView;

    iput-wide p3, p0, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda1;->f$2:J

    iput-wide p5, p0, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda1;->f$3:J

    iput-object p7, p0, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda1;->f$4:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    .line 0
    iget-object v0, p0, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda1;->f$0:Lru/stalker/hub/HubActivity;

    iget-object v1, p0, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda1;->f$1:Landroid/widget/TextView;

    iget-wide v2, p0, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda1;->f$2:J

    iget-wide v4, p0, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda1;->f$3:J

    iget-object v6, p0, Lru/stalker/hub/HubActivity$$ExternalSyntheticLambda1;->f$4:Landroid/widget/TextView;

    invoke-virtual/range {v0 .. v6}, Lru/stalker/hub/HubActivity;->lambda$showReserve$28$ru-stalker-hub-HubActivity(Landroid/widget/TextView;JJLandroid/widget/TextView;)V

    return-void
.end method
