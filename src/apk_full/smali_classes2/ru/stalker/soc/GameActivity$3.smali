.class Lru/stalker/soc/GameActivity$3;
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

    .line 318
    iput-object p1, p0, Lru/stalker/soc/GameActivity$3;->this$0:Lru/stalker/soc/GameActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 5

    .line 321
    :try_start_0
    invoke-static {}, Lru/stalker/soc/GameActivity;->nativeMenuState()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 323
    iget-object v1, p0, Lru/stalker/soc/GameActivity$3;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v1}, Lru/stalker/soc/GameActivity;->-$$Nest$fgetcontrols(Lru/stalker/soc/GameActivity;)Lru/stalker/soc/TouchControls;

    move-result-object v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-eqz v1, :cond_1

    and-int/lit8 v1, v0, 0x40

    const/4 v4, 0x4

    if-eqz v1, :cond_0

    .line 325
    iget-object v1, p0, Lru/stalker/soc/GameActivity$3;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v1}, Lru/stalker/soc/GameActivity;->-$$Nest$fgetloadHidControls(Lru/stalker/soc/GameActivity;)Z

    move-result v1

    if-nez v1, :cond_1

    iget-object v1, p0, Lru/stalker/soc/GameActivity$3;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v1}, Lru/stalker/soc/GameActivity;->-$$Nest$fgetcontrols(Lru/stalker/soc/GameActivity;)Lru/stalker/soc/TouchControls;

    move-result-object v1

    invoke-virtual {v1}, Lru/stalker/soc/TouchControls;->getVisibility()I

    move-result v1

    if-nez v1, :cond_1

    .line 326
    iget-object v1, p0, Lru/stalker/soc/GameActivity$3;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v1, v2}, Lru/stalker/soc/GameActivity;->-$$Nest$fputloadHidControls(Lru/stalker/soc/GameActivity;Z)V

    .line 327
    iget-object v1, p0, Lru/stalker/soc/GameActivity$3;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v1}, Lru/stalker/soc/GameActivity;->-$$Nest$fgetcontrols(Lru/stalker/soc/GameActivity;)Lru/stalker/soc/TouchControls;

    move-result-object v1

    invoke-virtual {v1}, Lru/stalker/soc/TouchControls;->releaseAll()V

    .line 328
    iget-object v1, p0, Lru/stalker/soc/GameActivity$3;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v1}, Lru/stalker/soc/GameActivity;->-$$Nest$fgetcontrols(Lru/stalker/soc/GameActivity;)Lru/stalker/soc/TouchControls;

    move-result-object v1

    invoke-virtual {v1, v4}, Lru/stalker/soc/TouchControls;->setVisibility(I)V

    goto :goto_0

    .line 330
    :cond_0
    iget-object v1, p0, Lru/stalker/soc/GameActivity$3;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v1}, Lru/stalker/soc/GameActivity;->-$$Nest$fgetloadHidControls(Lru/stalker/soc/GameActivity;)Z

    move-result v1

    if-eqz v1, :cond_1

    .line 331
    iget-object v1, p0, Lru/stalker/soc/GameActivity$3;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v1, v3}, Lru/stalker/soc/GameActivity;->-$$Nest$fputloadHidControls(Lru/stalker/soc/GameActivity;Z)V

    .line 332
    iget-object v1, p0, Lru/stalker/soc/GameActivity$3;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v1}, Lru/stalker/soc/GameActivity;->-$$Nest$fgetcontrols(Lru/stalker/soc/GameActivity;)Lru/stalker/soc/TouchControls;

    move-result-object v1

    invoke-virtual {v1}, Lru/stalker/soc/TouchControls;->getVisibility()I

    move-result v1

    if-ne v1, v4, :cond_1

    iget-object v1, p0, Lru/stalker/soc/GameActivity$3;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v1}, Lru/stalker/soc/GameActivity;->-$$Nest$fgetcontrols(Lru/stalker/soc/GameActivity;)Lru/stalker/soc/TouchControls;

    move-result-object v1

    invoke-virtual {v1, v3}, Lru/stalker/soc/TouchControls;->setVisibility(I)V

    :cond_1
    :goto_0
    const/4 v1, 0x3

    and-int/2addr v0, v1

    if-ne v0, v1, :cond_3

    .line 335
    iget-object v0, p0, Lru/stalker/soc/GameActivity$3;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v0}, Lru/stalker/soc/GameActivity;->-$$Nest$fgetctrlPanel(Lru/stalker/soc/GameActivity;)Lru/stalker/soc/ControlsPanel;

    move-result-object v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lru/stalker/soc/GameActivity$3;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v0}, Lru/stalker/soc/GameActivity;->-$$Nest$fgetshopView(Lru/stalker/soc/GameActivity;)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lru/stalker/soc/GameActivity$3;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v0}, Lru/stalker/soc/GameActivity;->-$$Nest$fgettalkShown(Lru/stalker/soc/GameActivity;)Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lru/stalker/soc/GameActivity$3;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v0}, Lru/stalker/soc/GameActivity;->-$$Nest$fgetinvShown(Lru/stalker/soc/GameActivity;)Z

    move-result v0

    if-nez v0, :cond_3

    iget-object v0, p0, Lru/stalker/soc/GameActivity$3;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v0}, Lru/stalker/soc/GameActivity;->-$$Nest$fgetcontrols(Lru/stalker/soc/GameActivity;)Lru/stalker/soc/TouchControls;

    move-result-object v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lru/stalker/soc/GameActivity$3;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v0}, Lru/stalker/soc/GameActivity;->-$$Nest$fgetcontrols(Lru/stalker/soc/GameActivity;)Lru/stalker/soc/TouchControls;

    move-result-object v0

    .line 336
    invoke-virtual {v0}, Lru/stalker/soc/TouchControls;->isEditing()Z

    move-result v0

    if-nez v0, :cond_3

    :cond_2
    move v0, v2

    goto :goto_1

    :cond_3
    move v0, v3

    .line 337
    :goto_1
    iget-object v1, p0, Lru/stalker/soc/GameActivity$3;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v1}, Lru/stalker/soc/GameActivity;->-$$Nest$fgetlayoutChip(Lru/stalker/soc/GameActivity;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v1

    if-nez v1, :cond_4

    goto :goto_2

    :cond_4
    move v2, v3

    :goto_2
    if-eq v0, v2, :cond_6

    .line 339
    iget-object v1, p0, Lru/stalker/soc/GameActivity$3;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v1}, Lru/stalker/soc/GameActivity;->-$$Nest$fgetlayoutChip(Lru/stalker/soc/GameActivity;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    if-eqz v0, :cond_5

    .line 341
    iget-object v1, p0, Lru/stalker/soc/GameActivity$3;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v1}, Lru/stalker/soc/GameActivity;->-$$Nest$fgetlayoutChip(Lru/stalker/soc/GameActivity;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 342
    iget-object v1, p0, Lru/stalker/soc/GameActivity$3;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v1}, Lru/stalker/soc/GameActivity;->-$$Nest$fgetlayoutChip(Lru/stalker/soc/GameActivity;)Landroid/widget/LinearLayout;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 343
    iget-object v1, p0, Lru/stalker/soc/GameActivity$3;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v1}, Lru/stalker/soc/GameActivity;->-$$Nest$fgetlayoutChip(Lru/stalker/soc/GameActivity;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const-wide/16 v2, 0x104

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_3

    .line 344
    :cond_5
    iget-object v1, p0, Lru/stalker/soc/GameActivity$3;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v1}, Lru/stalker/soc/GameActivity;->-$$Nest$fgetlayoutChip(Lru/stalker/soc/GameActivity;)Landroid/widget/LinearLayout;

    move-result-object v1

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_6
    :goto_3
    if-eqz v0, :cond_7

    .line 346
    iget-object v0, p0, Lru/stalker/soc/GameActivity$3;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v0}, Lru/stalker/soc/GameActivity;->-$$Nest$malignChip(Lru/stalker/soc/GameActivity;)V

    .line 347
    :cond_7
    iget-object v0, p0, Lru/stalker/soc/GameActivity$3;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v0}, Lru/stalker/soc/GameActivity;->-$$Nest$fgetlayoutTick(Lru/stalker/soc/GameActivity;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x190

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :catchall_0
    return-void
.end method
