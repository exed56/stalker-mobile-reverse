.class Lru/stalker/cs/SocialPage$15;
.super Ljava/lang/Object;
.source "SocialPage.java"

# interfaces
.implements Lru/stalker/cs/LivePage$Host;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/cs/SocialPage;->openLive()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/cs/SocialPage;


# direct methods
.method constructor <init>(Lru/stalker/cs/SocialPage;)V
    .locals 0

    .line 3338
    iput-object p1, p0, Lru/stalker/cs/SocialPage$15;->this$0:Lru/stalker/cs/SocialPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 1

    .line 3339
    iget-object v0, p0, Lru/stalker/cs/SocialPage$15;->this$0:Lru/stalker/cs/SocialPage;

    invoke-static {v0}, Lru/stalker/cs/SocialPage;->-$$Nest$mcloseLive(Lru/stalker/cs/SocialPage;)V

    return-void
.end method

.method public icon(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 1

    .line 3347
    iget-object v0, p0, Lru/stalker/cs/SocialPage$15;->this$0:Lru/stalker/cs/SocialPage;

    invoke-static {v0}, Lru/stalker/cs/SocialPage;->-$$Nest$fgeticons(Lru/stalker/cs/SocialPage;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Bitmap;

    return-object p1
.end method

.method synthetic lambda$openDossier$0$ru-stalker-cs-SocialPage$15(Ljava/lang/String;)V
    .locals 1

    .line 3343
    iget-object v0, p0, Lru/stalker/cs/SocialPage$15;->this$0:Lru/stalker/cs/SocialPage;

    invoke-static {v0, p1}, Lru/stalker/cs/SocialPage;->-$$Nest$mbuildDossier(Lru/stalker/cs/SocialPage;Ljava/lang/String;)V

    return-void
.end method

.method public openDossier(Ljava/lang/String;)V
    .locals 2

    .line 3342
    iget-object v0, p0, Lru/stalker/cs/SocialPage$15;->this$0:Lru/stalker/cs/SocialPage;

    invoke-static {v0}, Lru/stalker/cs/SocialPage;->-$$Nest$fgetlive(Lru/stalker/cs/SocialPage;)Lru/stalker/cs/LivePage;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/cs/SocialPage$15;->this$0:Lru/stalker/cs/SocialPage;

    invoke-static {v0}, Lru/stalker/cs/SocialPage;->-$$Nest$fgetlive(Lru/stalker/cs/SocialPage;)Lru/stalker/cs/LivePage;

    move-result-object v0

    invoke-virtual {v0}, Lru/stalker/cs/LivePage;->view()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/cs/SocialPage$15;->this$0:Lru/stalker/cs/SocialPage;

    invoke-static {v0}, Lru/stalker/cs/SocialPage;->-$$Nest$fgetroot(Lru/stalker/cs/SocialPage;)Landroid/widget/FrameLayout;

    move-result-object v0

    iget-object v1, p0, Lru/stalker/cs/SocialPage$15;->this$0:Lru/stalker/cs/SocialPage;

    invoke-static {v1}, Lru/stalker/cs/SocialPage;->-$$Nest$fgetlive(Lru/stalker/cs/SocialPage;)Lru/stalker/cs/LivePage;

    move-result-object v1

    invoke-virtual {v1}, Lru/stalker/cs/LivePage;->view()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 3343
    :cond_0
    iget-object v0, p0, Lru/stalker/cs/SocialPage$15;->this$0:Lru/stalker/cs/SocialPage;

    new-instance v1, Lru/stalker/cs/SocialPage$15$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lru/stalker/cs/SocialPage$15$$ExternalSyntheticLambda0;-><init>(Lru/stalker/cs/SocialPage$15;Ljava/lang/String;)V

    invoke-static {v0, v1}, Lru/stalker/cs/SocialPage;->-$$Nest$mgo(Lru/stalker/cs/SocialPage;Ljava/lang/Runnable;)V

    .line 3344
    iget-object p1, p0, Lru/stalker/cs/SocialPage$15;->this$0:Lru/stalker/cs/SocialPage;

    invoke-static {p1}, Lru/stalker/cs/SocialPage;->-$$Nest$fgetstack(Lru/stalker/cs/SocialPage;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-static {p1, v0}, Lru/stalker/cs/SocialPage;->-$$Nest$fputliveReturnDepth(Lru/stalker/cs/SocialPage;I)V

    return-void
.end method

.method public shopDir()Ljava/io/File;
    .locals 1

    .line 3346
    iget-object v0, p0, Lru/stalker/cs/SocialPage$15;->this$0:Lru/stalker/cs/SocialPage;

    invoke-static {v0}, Lru/stalker/cs/SocialPage;->-$$Nest$fgethost(Lru/stalker/cs/SocialPage;)Lru/stalker/cs/SocialPage$Host;

    move-result-object v0

    invoke-interface {v0}, Lru/stalker/cs/SocialPage$Host;->shopDir()Ljava/io/File;

    move-result-object v0

    return-object v0
.end method
