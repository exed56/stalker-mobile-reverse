.class public final synthetic Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda220;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/anomaly/AvatarForge$Done;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/SocialPage;

.field public final synthetic f$1:Lru/stalker/anomaly/SocialViews$Avatar;

.field public final synthetic f$2:Lru/stalker/anomaly/SocialViews$Grid;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/SocialPage;Lru/stalker/anomaly/SocialViews$Avatar;Lru/stalker/anomaly/SocialViews$Grid;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda220;->f$0:Lru/stalker/anomaly/SocialPage;

    iput-object p2, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda220;->f$1:Lru/stalker/anomaly/SocialViews$Avatar;

    iput-object p3, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda220;->f$2:Lru/stalker/anomaly/SocialViews$Grid;

    return-void
.end method


# virtual methods
.method public final wear(I)V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda220;->f$0:Lru/stalker/anomaly/SocialPage;

    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda220;->f$1:Lru/stalker/anomaly/SocialViews$Avatar;

    iget-object v2, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda220;->f$2:Lru/stalker/anomaly/SocialViews$Grid;

    invoke-virtual {v0, v1, v2, p1}, Lru/stalker/anomaly/SocialPage;->lambda$buildEditor$456$ru-stalker-anomaly-SocialPage(Lru/stalker/anomaly/SocialViews$Avatar;Lru/stalker/anomaly/SocialViews$Grid;I)V

    return-void
.end method
