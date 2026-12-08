.class public final synthetic Lru/stalker/cop/SocialPage$27$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/SocialPage$27;

.field public final synthetic f$1:Ljava/util/List;

.field public final synthetic f$2:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/SocialPage$27;Ljava/util/List;Ljava/lang/Runnable;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/SocialPage$27$$ExternalSyntheticLambda0;->f$0:Lru/stalker/cop/SocialPage$27;

    iput-object p2, p0, Lru/stalker/cop/SocialPage$27$$ExternalSyntheticLambda0;->f$1:Ljava/util/List;

    iput-object p3, p0, Lru/stalker/cop/SocialPage$27$$ExternalSyntheticLambda0;->f$2:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/cop/SocialPage$27$$ExternalSyntheticLambda0;->f$0:Lru/stalker/cop/SocialPage$27;

    iget-object v1, p0, Lru/stalker/cop/SocialPage$27$$ExternalSyntheticLambda0;->f$1:Ljava/util/List;

    iget-object v2, p0, Lru/stalker/cop/SocialPage$27$$ExternalSyntheticLambda0;->f$2:Ljava/lang/Runnable;

    invoke-virtual {v0, v1, v2, p1}, Lru/stalker/cop/SocialPage$27;->lambda$run$0$ru-stalker-cop-SocialPage$27(Ljava/util/List;Ljava/lang/Runnable;Landroid/view/View;)V

    return-void
.end method
