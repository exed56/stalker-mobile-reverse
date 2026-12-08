.class public final synthetic Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda64;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/SocialPage;

.field public final synthetic f$1:J

.field public final synthetic f$2:Landroid/view/View;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/SocialPage;JLandroid/view/View;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda64;->f$0:Lru/stalker/soc/SocialPage;

    iput-wide p2, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda64;->f$1:J

    iput-object p4, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda64;->f$2:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda64;->f$0:Lru/stalker/soc/SocialPage;

    iget-wide v1, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda64;->f$1:J

    iget-object v3, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda64;->f$2:Landroid/view/View;

    invoke-virtual {v0, v1, v2, v3}, Lru/stalker/soc/SocialPage;->lambda$dmAppend$45$ru-stalker-soc-SocialPage(JLandroid/view/View;)V

    return-void
.end method
