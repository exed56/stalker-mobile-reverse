.class public final synthetic Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda230;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/ns/SocialPage;

.field public final synthetic f$1:Z

.field public final synthetic f$2:[Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ns/SocialPage;Z[Landroid/widget/TextView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda230;->f$0:Lru/stalker/ns/SocialPage;

    iput-boolean p2, p0, Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda230;->f$1:Z

    iput-object p3, p0, Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda230;->f$2:[Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda230;->f$0:Lru/stalker/ns/SocialPage;

    iget-boolean v1, p0, Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda230;->f$1:Z

    iget-object v2, p0, Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda230;->f$2:[Landroid/widget/TextView;

    invoke-virtual {v0, v1, v2, p1}, Lru/stalker/ns/SocialPage;->lambda$renderHub$53$ru-stalker-ns-SocialPage(Z[Landroid/widget/TextView;Landroid/view/View;)V

    return-void
.end method
