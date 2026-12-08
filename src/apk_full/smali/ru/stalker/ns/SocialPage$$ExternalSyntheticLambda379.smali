.class public final synthetic Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda379;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/ns/SocialPage;

.field public final synthetic f$1:Landroid/widget/EditText;

.field public final synthetic f$2:[I

.field public final synthetic f$3:Lru/stalker/ns/SocialViews$Avatar;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ns/SocialPage;Landroid/widget/EditText;[ILru/stalker/ns/SocialViews$Avatar;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda379;->f$0:Lru/stalker/ns/SocialPage;

    iput-object p2, p0, Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda379;->f$1:Landroid/widget/EditText;

    iput-object p3, p0, Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda379;->f$2:[I

    iput-object p4, p0, Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda379;->f$3:Lru/stalker/ns/SocialViews$Avatar;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda379;->f$0:Lru/stalker/ns/SocialPage;

    iget-object v1, p0, Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda379;->f$1:Landroid/widget/EditText;

    iget-object v2, p0, Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda379;->f$2:[I

    iget-object v3, p0, Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda379;->f$3:Lru/stalker/ns/SocialViews$Avatar;

    invoke-virtual {v0, v1, v2, v3}, Lru/stalker/ns/SocialPage;->lambda$buildJoin$16$ru-stalker-ns-SocialPage(Landroid/widget/EditText;[ILru/stalker/ns/SocialViews$Avatar;)V

    return-void
.end method
