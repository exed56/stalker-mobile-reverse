.class Lru/stalker/ts/SocialPage$15;
.super Ljava/lang/Object;
.source "SocialPage.java"

# interfaces
.implements Lru/stalker/ts/LivePage$Host;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/ts/SocialPage;->openLive()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/ts/SocialPage;


# direct methods
.method constructor <init>(Lru/stalker/ts/SocialPage;)V
    .locals 0

    .line 3351
    iput-object p1, p0, Lru/stalker/ts/SocialPage$15;->this$0:Lru/stalker/ts/SocialPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public close()V
    .locals 1

    .line 3352
    iget-object v0, p0, Lru/stalker/ts/SocialPage$15;->this$0:Lru/stalker/ts/SocialPage;

    invoke-static {v0}, Lru/stalker/ts/SocialPage;->-$$Nest$mcloseLive(Lru/stalker/ts/SocialPage;)V

    return-void
.end method

.method public icon(Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 1

    .line 3360
    iget-object v0, p0, Lru/stalker/ts/SocialPage$15;->this$0:Lru/stalker/ts/SocialPage;

    invoke-static {v0}, Lru/stalker/ts/SocialPage;->-$$Nest$fgeticons(Lru/stalker/ts/SocialPage;)Ljava/util/Map;

    move-result-object v0

    invoke-interface {v0, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p1

    check-cast p1, Landroid/graphics/Bitmap;

    return-object p1
.end method

.method synthetic lambda$openDossier$0$ru-stalker-ts-SocialPage$15(Ljava/lang/String;)V
    .locals 1

    .line 3356
    iget-object v0, p0, Lru/stalker/ts/SocialPage$15;->this$0:Lru/stalker/ts/SocialPage;

    invoke-static {v0, p1}, Lru/stalker/ts/SocialPage;->-$$Nest$mbuildDossier(Lru/stalker/ts/SocialPage;Ljava/lang/String;)V

    return-void
.end method

.method public openDossier(Ljava/lang/String;)V
    .locals 2

    .line 3355
    iget-object v0, p0, Lru/stalker/ts/SocialPage$15;->this$0:Lru/stalker/ts/SocialPage;

    invoke-static {v0}, Lru/stalker/ts/SocialPage;->-$$Nest$fgetlive(Lru/stalker/ts/SocialPage;)Lru/stalker/ts/LivePage;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/ts/SocialPage$15;->this$0:Lru/stalker/ts/SocialPage;

    invoke-static {v0}, Lru/stalker/ts/SocialPage;->-$$Nest$fgetlive(Lru/stalker/ts/SocialPage;)Lru/stalker/ts/LivePage;

    move-result-object v0

    invoke-virtual {v0}, Lru/stalker/ts/LivePage;->view()Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/ts/SocialPage$15;->this$0:Lru/stalker/ts/SocialPage;

    invoke-static {v0}, Lru/stalker/ts/SocialPage;->-$$Nest$fgetroot(Lru/stalker/ts/SocialPage;)Landroid/widget/FrameLayout;

    move-result-object v0

    iget-object v1, p0, Lru/stalker/ts/SocialPage$15;->this$0:Lru/stalker/ts/SocialPage;

    invoke-static {v1}, Lru/stalker/ts/SocialPage;->-$$Nest$fgetlive(Lru/stalker/ts/SocialPage;)Lru/stalker/ts/LivePage;

    move-result-object v1

    invoke-virtual {v1}, Lru/stalker/ts/LivePage;->view()Landroid/view/View;

    move-result-object v1

    invoke-virtual {v0, v1}, Landroid/widget/FrameLayout;->removeView(Landroid/view/View;)V

    .line 3356
    :cond_0
    iget-object v0, p0, Lru/stalker/ts/SocialPage$15;->this$0:Lru/stalker/ts/SocialPage;

    new-instance v1, Lru/stalker/ts/SocialPage$15$$ExternalSyntheticLambda0;

    invoke-direct {v1, p0, p1}, Lru/stalker/ts/SocialPage$15$$ExternalSyntheticLambda0;-><init>(Lru/stalker/ts/SocialPage$15;Ljava/lang/String;)V

    invoke-static {v0, v1}, Lru/stalker/ts/SocialPage;->-$$Nest$mgo(Lru/stalker/ts/SocialPage;Ljava/lang/Runnable;)V

    .line 3357
    iget-object p1, p0, Lru/stalker/ts/SocialPage$15;->this$0:Lru/stalker/ts/SocialPage;

    invoke-static {p1}, Lru/stalker/ts/SocialPage;->-$$Nest$fgetstack(Lru/stalker/ts/SocialPage;)Ljava/util/ArrayList;

    move-result-object v0

    invoke-virtual {v0}, Ljava/util/ArrayList;->size()I

    move-result v0

    invoke-static {p1, v0}, Lru/stalker/ts/SocialPage;->-$$Nest$fputliveReturnDepth(Lru/stalker/ts/SocialPage;I)V

    return-void
.end method

.method public shopDir()Ljava/io/File;
    .locals 1

    .line 3359
    iget-object v0, p0, Lru/stalker/ts/SocialPage$15;->this$0:Lru/stalker/ts/SocialPage;

    invoke-static {v0}, Lru/stalker/ts/SocialPage;->-$$Nest$fgethost(Lru/stalker/ts/SocialPage;)Lru/stalker/ts/SocialPage$Host;

    move-result-object v0

    invoke-interface {v0}, Lru/stalker/ts/SocialPage$Host;->shopDir()Ljava/io/File;

    move-result-object v0

    return-object v0
.end method
