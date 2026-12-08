.class public final synthetic Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda263;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnLongClickListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/SocialPage;

.field public final synthetic f$1:Z

.field public final synthetic f$2:J


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/SocialPage;ZJ)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda263;->f$0:Lru/stalker/anomaly/SocialPage;

    iput-boolean p2, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda263;->f$1:Z

    iput-wide p3, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda263;->f$2:J

    return-void
.end method


# virtual methods
.method public final onLongClick(Landroid/view/View;)Z
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda263;->f$0:Lru/stalker/anomaly/SocialPage;

    iget-boolean v1, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda263;->f$1:Z

    iget-wide v2, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda263;->f$2:J

    invoke-virtual {v0, v1, v2, v3, p1}, Lru/stalker/anomaly/SocialPage;->lambda$dmAppend$46$ru-stalker-anomaly-SocialPage(ZJLandroid/view/View;)Z

    move-result p1

    return p1
.end method
