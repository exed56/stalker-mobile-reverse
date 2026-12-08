.class public final synthetic Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda112;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:[I

.field public final synthetic f$1:Lru/stalker/soc/SocialViews$Avatar;


# direct methods
.method public synthetic constructor <init>([ILru/stalker/soc/SocialViews$Avatar;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda112;->f$0:[I

    iput-object p2, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda112;->f$1:Lru/stalker/soc/SocialViews$Avatar;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda112;->f$0:[I

    iget-object v1, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda112;->f$1:Lru/stalker/soc/SocialViews$Avatar;

    invoke-static {v0, v1, p1}, Lru/stalker/soc/SocialPage;->lambda$buildJoin$14([ILru/stalker/soc/SocialViews$Avatar;Landroid/view/View;)V

    return-void
.end method
