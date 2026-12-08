.class public final synthetic Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda281;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/anomaly/SocialPage$Reply;


# instance fields
.field public final synthetic f$0:Landroid/widget/TextView;

.field public final synthetic f$1:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Landroid/widget/TextView;Landroid/widget/TextView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda281;->f$0:Landroid/widget/TextView;

    iput-object p2, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda281;->f$1:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final done(Lru/stalker/anomaly/ShopApi$Reply;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda281;->f$0:Landroid/widget/TextView;

    iget-object v1, p0, Lru/stalker/anomaly/SocialPage$$ExternalSyntheticLambda281;->f$1:Landroid/widget/TextView;

    invoke-static {v0, v1, p1}, Lru/stalker/anomaly/SocialPage;->lambda$clanChatCard$397(Landroid/widget/TextView;Landroid/widget/TextView;Lru/stalker/anomaly/ShopApi$Reply;)V

    return-void
.end method
