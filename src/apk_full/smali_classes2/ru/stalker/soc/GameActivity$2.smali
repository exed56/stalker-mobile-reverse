.class Lru/stalker/soc/GameActivity$2;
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

    .line 300
    iput-object p1, p0, Lru/stalker/soc/GameActivity$2;->this$0:Lru/stalker/soc/GameActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 303
    :try_start_0
    invoke-static {}, Lru/stalker/soc/GameActivity;->nativeVideoSkippable()Z

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 304
    iget-object v1, p0, Lru/stalker/soc/GameActivity$2;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v1}, Lru/stalker/soc/GameActivity;->-$$Nest$fgetskipBtn(Lru/stalker/soc/GameActivity;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/TextView;->getVisibility()I

    move-result v1

    const/4 v2, 0x0

    if-nez v1, :cond_0

    const/4 v1, 0x1

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    if-eq v0, v1, :cond_2

    .line 306
    iget-object v1, p0, Lru/stalker/soc/GameActivity$2;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v1}, Lru/stalker/soc/GameActivity;->-$$Nest$fgetskipBtn(Lru/stalker/soc/GameActivity;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    if-eqz v0, :cond_1

    .line 308
    iget-object v0, p0, Lru/stalker/soc/GameActivity$2;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v0}, Lru/stalker/soc/GameActivity;->-$$Nest$fgetskipBtn(Lru/stalker/soc/GameActivity;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TextView;->bringToFront()V

    .line 309
    iget-object v0, p0, Lru/stalker/soc/GameActivity$2;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v0}, Lru/stalker/soc/GameActivity;->-$$Nest$fgetskipBtn(Lru/stalker/soc/GameActivity;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 310
    iget-object v0, p0, Lru/stalker/soc/GameActivity$2;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v0}, Lru/stalker/soc/GameActivity;->-$$Nest$fgetskipBtn(Lru/stalker/soc/GameActivity;)Landroid/widget/TextView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setAlpha(F)V

    .line 311
    iget-object v0, p0, Lru/stalker/soc/GameActivity$2;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v0}, Lru/stalker/soc/GameActivity;->-$$Nest$fgetskipBtn(Lru/stalker/soc/GameActivity;)Landroid/widget/TextView;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/TextView;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const/high16 v1, 0x3f800000    # 1.0f

    invoke-virtual {v0, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    const-wide/16 v1, 0xdc

    invoke-virtual {v0, v1, v2}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_1

    .line 312
    :cond_1
    iget-object v0, p0, Lru/stalker/soc/GameActivity$2;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v0}, Lru/stalker/soc/GameActivity;->-$$Nest$fgetskipBtn(Lru/stalker/soc/GameActivity;)Landroid/widget/TextView;

    move-result-object v0

    const/16 v1, 0x8

    invoke-virtual {v0, v1}, Landroid/widget/TextView;->setVisibility(I)V

    .line 314
    :cond_2
    :goto_1
    iget-object v0, p0, Lru/stalker/soc/GameActivity$2;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v0}, Lru/stalker/soc/GameActivity;->-$$Nest$fgetskipTick(Lru/stalker/soc/GameActivity;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x12c

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :catchall_0
    return-void
.end method
