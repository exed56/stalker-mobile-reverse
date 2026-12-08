.class public final synthetic Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda236;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/cs/SocialPage;

.field public final synthetic f$1:Lru/stalker/cs/SocialViews$Avatar;

.field public final synthetic f$2:Lru/stalker/cs/SocialViews$Grid;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cs/SocialPage;Lru/stalker/cs/SocialViews$Avatar;Lru/stalker/cs/SocialViews$Grid;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda236;->f$0:Lru/stalker/cs/SocialPage;

    iput-object p2, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda236;->f$1:Lru/stalker/cs/SocialViews$Avatar;

    iput-object p3, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda236;->f$2:Lru/stalker/cs/SocialViews$Grid;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda236;->f$0:Lru/stalker/cs/SocialPage;

    iget-object v1, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda236;->f$1:Lru/stalker/cs/SocialViews$Avatar;

    iget-object v2, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda236;->f$2:Lru/stalker/cs/SocialViews$Grid;

    invoke-virtual {v0, v1, v2, p1}, Lru/stalker/cs/SocialPage;->lambda$buildEditor$464$ru-stalker-cs-SocialPage(Lru/stalker/cs/SocialViews$Avatar;Lru/stalker/cs/SocialViews$Grid;Landroid/view/View;)V

    return-void
.end method
