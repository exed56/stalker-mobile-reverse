.class Lru/stalker/soc/SocialPage$15;
.super Ljava/lang/Object;
.source "SocialPage.java"

# interfaces
.implements Lru/stalker/soc/LivePage$Host;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/soc/SocialPage;->openLive()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/soc/SocialPage;


# direct methods
.method constructor <init>(Lru/stalker/soc/SocialPage;)V
    .locals 0

    .line 3336
    iput-object p1, p0, Lru/stalker/soc/SocialPage$15;->this$0:Lru/stalker/soc/SocialPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 1

    .line 3337
    iget-object v0, p0, Lru/stalker/soc/SocialPage$15;->this$0:Lru/stalker/soc/SocialPage;

    invoke-static {v0}, Lru/stalker/soc/SocialPage;->-$$Nest$mcloseLive(Lru/stalker/soc/SocialPage;)V

    return-void
.end method

.method public icon(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 1

    .line 3345
    iget-object v0, p0, Lru/stalker/soc/SocialPage$15;->this$0:Lru/stalker/soc/SocialPage;

    invoke-static {v0}, Lru/stalker/soc/SocialPage;->-$$Nest$fgeticons(Lru/stalker/soc/SocialPage;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Bitmap;

    return-object p1
.end method

.method synthetic lambda$openDossier$0$ru-stalker-soc-SocialPage$15(Ljava/lang/String;)V
    .locals 1

    .line 3341
    iget-object v0, p0, Lru/stalker/soc/SocialPage$15;->this$0:Lru/stalker/soc/SocialPage;

    invoke-static {v0, p1}, Lru/stalker/soc/SocialPage;->-$$Nest$mbuildDossier(Lru/stalker/soc/SocialPage;Ljava/lang/String;)V

    return-void
.end method

.method public openDossier(Ljava/lang/String;)V
    .locals 2

    .line 3340
    iget-object v0, p0, Lru/stalker/soc/SocialPage$15;->this$0:Lru/stalker/soc/SocialPage;

    invoke-static {v0}, Lru/stalker/soc/SocialPage;->-$$Nest$fgetlive(Lru/stalker/soc/SocialPage;)Lru/stalker/soc/LivePage;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/soc/SocialPage$15;->this$0:Lru/stalker/soc/SocialPage;

    invoke-static {v0}, Lru/stalker/soc/SocialPage;->-$$Nest$fgetlive(Lru/stalker/soc/SocialPage;)Lru/stalker/soc/LivePage;

    move-result-object v0

    invoke-virtual {v0}, Lru/stalker/soc/LivePage;->view()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/soc/SocialPage$15;->this$0:Lru/stalker/soc/SocialPage;

    invoke-static {v0}, Lru/stalker/soc/SocialPage;->-$$Nest$fgetroot(Lru/stalker/soc/SocialPage;)Landroid/widget/FrameLayout;

    move-result-object v0

    iget-object v1, p0, Lru/stalker/soc/SocialPage$15;->this$0:Lru/stalker/soc/SocialPage;

    invoke-static {v1}, Lru/stalker/soc/SocialPage;->-$$Nest$fgetlive(Lru/stalker/soc/SocialPage;)Lru/stalker/soc/LivePage;

    move-result-object v1

    invoke-virtual {v1}, Lru/stalker/soc/LivePage;->view()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 3341
    :cond_0
    iget-object v0, p0, Lru/stalker/soc/SocialPage$15;->this$0:Lru/stalker/soc/SocialPage;

    new-instance v1, Lru/stalker/soc/SocialPage$15$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lru/stalker/soc/SocialPage$15$$ExternalSyntheticLambda0;-><init>(Lru/stalker/soc/SocialPage$15;Ljava/lang/String;)V

    invoke-static {v0, v1}, Lru/stalker/soc/SocialPage;->-$$Nest$mgo(Lru/stalker/soc/SocialPage;Ljava/lang/Runnable;)V

    .line 3342
    iget-object p1, p0, Lru/stalker/soc/SocialPage$15;->this$0:Lru/stalker/soc/SocialPage;

    invoke-static {p1}, Lru/stalker/soc/SocialPage;->-$$Nest$fgetstack(Lru/stalker/soc/SocialPage;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-static {p1, v0}, Lru/stalker/soc/SocialPage;->-$$Nest$fputliveReturnDepth(Lru/stalker/soc/SocialPage;I)V

    return-void
.end method

.method public shopDir()Ljava/io/File;
    .locals 1

    .line 3344
    iget-object v0, p0, Lru/stalker/soc/SocialPage$15;->this$0:Lru/stalker/soc/SocialPage;

    invoke-static {v0}, Lru/stalker/soc/SocialPage;->-$$Nest$fgethost(Lru/stalker/soc/SocialPage;)Lru/stalker/soc/SocialPage$Host;

    move-result-object v0

    invoke-interface {v0}, Lru/stalker/soc/SocialPage$Host;->shopDir()Ljava/io/File;

    move-result-object v0

    return-object v0
.end method
