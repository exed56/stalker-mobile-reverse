.class public final synthetic Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda216;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/SocialPage;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/SocialPage;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda216;->f$0:Lru/stalker/soc/SocialPage;

    iput-boolean p2, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda216;->f$1:Z

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda216;->f$0:Lru/stalker/soc/SocialPage;

    iget-boolean v1, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda216;->f$1:Z

    invoke-virtual {v0, v1, p1}, Lru/stalker/soc/SocialPage;->lambda$renderDossier$242$ru-stalker-soc-SocialPage(ZLandroid/view/View;)V

    return-void
.end method
