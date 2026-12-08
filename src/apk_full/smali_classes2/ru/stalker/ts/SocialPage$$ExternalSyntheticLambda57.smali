.class public final synthetic Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda57;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/ts/SocialPage;

.field public final synthetic f$1:Lru/stalker/ts/SocialViews$Avatar;

.field public final synthetic f$2:Lru/stalker/ts/SocialViews$Grid;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ts/SocialPage;Lru/stalker/ts/SocialViews$Avatar;Lru/stalker/ts/SocialViews$Grid;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda57;->f$0:Lru/stalker/ts/SocialPage;

    iput-object p2, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda57;->f$1:Lru/stalker/ts/SocialViews$Avatar;

    iput-object p3, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda57;->f$2:Lru/stalker/ts/SocialViews$Grid;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda57;->f$0:Lru/stalker/ts/SocialPage;

    iget-object v1, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda57;->f$1:Lru/stalker/ts/SocialViews$Avatar;

    iget-object v2, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda57;->f$2:Lru/stalker/ts/SocialViews$Grid;

    invoke-virtual {v0, v1, v2, p1}, Lru/stalker/ts/SocialPage;->lambda$buildEditor$464$ru-stalker-ts-SocialPage(Lru/stalker/ts/SocialViews$Avatar;Lru/stalker/ts/SocialViews$Grid;Landroid/view/View;)V

    return-void
.end method
