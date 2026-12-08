.class public final synthetic Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda135;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/SocialPage;

.field public final synthetic f$1:J


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/SocialPage;J)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda135;->f$0:Lru/stalker/cop/SocialPage;

    iput-wide p2, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda135;->f$1:J

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda135;->f$0:Lru/stalker/cop/SocialPage;

    iget-wide v1, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda135;->f$1:J

    invoke-virtual {v0, v1, v2}, Lru/stalker/cop/SocialPage;->lambda$airRow$74$ru-stalker-cop-SocialPage(J)V

    return-void
.end method
