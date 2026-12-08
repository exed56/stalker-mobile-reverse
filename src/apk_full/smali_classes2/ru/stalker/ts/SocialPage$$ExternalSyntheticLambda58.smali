.class public final synthetic Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda58;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/ts/SocialPage;

.field public final synthetic f$1:I

.field public final synthetic f$2:Ljava/util/List;

.field public final synthetic f$3:Lru/stalker/ts/SocialViews$Avatar;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ts/SocialPage;ILjava/util/List;Lru/stalker/ts/SocialViews$Avatar;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda58;->f$0:Lru/stalker/ts/SocialPage;

    iput p2, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda58;->f$1:I

    iput-object p3, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda58;->f$2:Ljava/util/List;

    iput-object p4, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda58;->f$3:Lru/stalker/ts/SocialViews$Avatar;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda58;->f$0:Lru/stalker/ts/SocialPage;

    iget v1, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda58;->f$1:I

    iget-object v2, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda58;->f$2:Ljava/util/List;

    iget-object v3, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda58;->f$3:Lru/stalker/ts/SocialViews$Avatar;

    invoke-virtual {v0, v1, v2, v3, p1}, Lru/stalker/ts/SocialPage;->lambda$buildEditor$465$ru-stalker-ts-SocialPage(ILjava/util/List;Lru/stalker/ts/SocialViews$Avatar;Landroid/view/View;)V

    return-void
.end method
