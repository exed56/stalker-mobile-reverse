.class public final synthetic Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda135;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/cs/SocialPage;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cs/SocialPage;Ljava/lang/String;Landroid/widget/TextView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda135;->f$0:Lru/stalker/cs/SocialPage;

    iput-object p2, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda135;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda135;->f$2:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda135;->f$0:Lru/stalker/cs/SocialPage;

    iget-object v1, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda135;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda135;->f$2:Landroid/widget/TextView;

    invoke-virtual {v0, v1, v2}, Lru/stalker/cs/SocialPage;->lambda$coopLinkLine$376$ru-stalker-cs-SocialPage(Ljava/lang/String;Landroid/widget/TextView;)V

    return-void
.end method
