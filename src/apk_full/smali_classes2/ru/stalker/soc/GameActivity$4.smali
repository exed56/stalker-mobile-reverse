.class Lru/stalker/soc/GameActivity$4;
.super Ljava/lang/Object;
.source "GameActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/soc/GameActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/soc/GameActivity;


# direct methods
.method constructor <init>(Lru/stalker/soc/GameActivity;)V
    .locals 0

    .line 413
    iput-object p1, p0, Lru/stalker/soc/GameActivity$4;->this$0:Lru/stalker/soc/GameActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 415
    iget-object v0, p0, Lru/stalker/soc/GameActivity$4;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v0}, Lru/stalker/soc/GameActivity;->-$$Nest$fgetshotCatcher(Lru/stalker/soc/GameActivity;)Landroid/view/View;

    move-result-object v0

    if-eqz v0, :cond_5

    invoke-static {}, Lru/stalker/soc/GameActivity;->access$000()Landroid/view/ViewGroup;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_2

    :cond_0
    const/4 v0, 0x0

    .line 416
    :goto_0
    invoke-static {}, Lru/stalker/soc/GameActivity;->access$100()Landroid/view/ViewGroup;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    if-ge v0, v1, :cond_3

    .line 417
    invoke-static {}, Lru/stalker/soc/GameActivity;->access$200()Landroid/view/ViewGroup;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v1

    .line 418
    iget-object v2, p0, Lru/stalker/soc/GameActivity$4;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v2}, Lru/stalker/soc/GameActivity;->-$$Nest$fgetshotCatcher(Lru/stalker/soc/GameActivity;)Landroid/view/View;

    move-result-object v2

    if-eq v1, v2, :cond_2

    invoke-static {}, Lru/stalker/soc/GameActivity;->access$300()Lorg/libsdl/app/SDLSurface;

    move-result-object v2

    if-eq v1, v2, :cond_2

    invoke-virtual {v1}, Landroid/view/View;->getVisibility()I

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    const/4 v2, 0x4

    .line 419
    invoke-virtual {v1, v2}, Landroid/view/View;->setVisibility(I)V

    .line 420
    iget-object v2, p0, Lru/stalker/soc/GameActivity$4;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v2}, Lru/stalker/soc/GameActivity;->-$$Nest$fgetshotHidden(Lru/stalker/soc/GameActivity;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v1}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_2

    iget-object v2, p0, Lru/stalker/soc/GameActivity$4;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v2}, Lru/stalker/soc/GameActivity;->-$$Nest$fgetshotHidden(Lru/stalker/soc/GameActivity;)Ljava/util/List;

    move-result-object v2

    invoke-interface {v2, v1}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_2
    :goto_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    .line 422
    :cond_3
    invoke-static {}, Lru/stalker/soc/GameActivity;->access$500()Landroid/view/ViewGroup;

    move-result-object v0

    invoke-static {}, Lru/stalker/soc/GameActivity;->access$400()Landroid/view/ViewGroup;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewGroup;->getChildCount()I

    move-result v1

    add-int/lit8 v1, v1, -0x1

    invoke-virtual {v0, v1}, Landroid/view/ViewGroup;->getChildAt(I)Landroid/view/View;

    move-result-object v0

    iget-object v1, p0, Lru/stalker/soc/GameActivity$4;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v1}, Lru/stalker/soc/GameActivity;->-$$Nest$fgetshotCatcher(Lru/stalker/soc/GameActivity;)Landroid/view/View;

    move-result-object v1

    if-eq v0, v1, :cond_4

    iget-object v0, p0, Lru/stalker/soc/GameActivity$4;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v0}, Lru/stalker/soc/GameActivity;->-$$Nest$fgetshotCatcher(Lru/stalker/soc/GameActivity;)Landroid/view/View;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/View;->bringToFront()V

    .line 423
    :cond_4
    iget-object v0, p0, Lru/stalker/soc/GameActivity$4;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v0}, Lru/stalker/soc/GameActivity;->-$$Nest$fgetlayoutTick(Lru/stalker/soc/GameActivity;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0xfa

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_5
    :goto_2
    return-void
.end method
