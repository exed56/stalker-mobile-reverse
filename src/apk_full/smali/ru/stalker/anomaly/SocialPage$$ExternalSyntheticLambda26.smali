.class public final synthetic Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda26;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/anomaly/SocialViews$Podium$Tap;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/SocialPage;

.field public final synthetic f$1:Ljava/util/List;

.field public final synthetic f$2:Z


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/SocialPage;Ljava/util/List;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda26;->f$0:Lru/stalker/anomaly/SocialPage;

    iput-object p2, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda26;->f$1:Ljava/util/List;

    iput-boolean p3, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda26;->f$2:Z

    return-void
.end method


# virtual methods
.method public final on(I)V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda26;->f$0:Lru/stalker/anomaly/SocialPage;

    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda26;->f$1:Ljava/util/List;

    iget-boolean v2, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda26;->f$2:Z

    invoke-virtual {v0, v1, v2, p1}, Lru/stalker/anomaly/SocialPage;->lambda$showTop$291$ru-stalker-anomaly-SocialPage(Ljava/util/List;ZI)V

    return-void
.end method
