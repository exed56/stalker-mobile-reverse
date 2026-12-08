.class public final synthetic Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda99;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/cop/SocialPage$Reply;


# instance fields
.field public final synthetic f$0:Landroid/widget/EditText;

.field public final synthetic f$1:[I

.field public final synthetic f$2:Lru/stalker/cop/SocialViews$Avatar;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/EditText;[ILru/stalker/cop/SocialViews$Avatar;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda99;->f$0:Landroid/widget/EditText;

    iput-object p2, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda99;->f$1:[I

    iput-object p3, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda99;->f$2:Lru/stalker/cop/SocialViews$Avatar;

    return-void
.end method


# virtual methods
.method public final done(Lru/stalker/cop/ShopApi$Reply;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda99;->f$0:Landroid/widget/EditText;

    iget-object v1, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda99;->f$1:[I

    iget-object v2, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda99;->f$2:Lru/stalker/cop/SocialViews$Avatar;

    invoke-static {v0, v1, v2, p1}, Lru/stalker/cop/SocialPage;->lambda$buildJoin$15(Landroid/widget/EditText;[ILru/stalker/cop/SocialViews$Avatar;Lru/stalker/cop/ShopApi$Reply;)V

    return-void
.end method
