.class Lru/stalker/cop/GameActivity$2;
.super Ljava/lang/Object;
.source "GameActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/cop/GameActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/cop/GameActivity;


# direct methods
.method constructor <init>(Lru/stalker/cop/GameActivity;)V
    .locals 0

    .line 251
    iput-object p1, p0, Lru/stalker/cop/GameActivity$2;->this$0:Lru/stalker/cop/GameActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 254
    :try_start_0
    invoke-static {}, Lru/stalker/cop/GameActivity;->nativeMenuState()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v1, 0x3

    and-int/2addr v0, v1

    const/4 v2, 0x1

    const/4 v3, 0x0

    if-ne v0, v1, :cond_1

    .line 255
    iget-object v0, p0, Lru/stalker/cop/GameActivity$2;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {v0}, Lru/stalker/cop/GameActivity;->-$$Nest$fgetctrlPanel(Lru/stalker/cop/GameActivity;)Lru/stalker/cop/ControlsPanel;

    move-result-object v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/cop/GameActivity$2;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {v0}, Lru/stalker/cop/GameActivity;->-$$Nest$fgetshopView(Lru/stalker/cop/GameActivity;)Landroid/view/View;

    move-result-object v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/cop/GameActivity$2;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {v0}, Lru/stalker/cop/GameActivity;->-$$Nest$fgettalkShown(Lru/stalker/cop/GameActivity;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/cop/GameActivity$2;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {v0}, Lru/stalker/cop/GameActivity;->-$$Nest$fgetinvShown(Lru/stalker/cop/GameActivity;)Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/cop/GameActivity$2;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {v0}, Lru/stalker/cop/GameActivity;->-$$Nest$fgetcontrols(Lru/stalker/cop/GameActivity;)Lru/stalker/cop/TouchControls;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/cop/GameActivity$2;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {v0}, Lru/stalker/cop/GameActivity;->-$$Nest$fgetcontrols(Lru/stalker/cop/GameActivity;)Lru/stalker/cop/TouchControls;

    move-result-object v0

    .line 256
    invoke-virtual {v0}, Lru/stalker/cop/TouchControls;->isEditing()Z

    move-result v0

    if-nez v0, :cond_1

    :cond_0
    move v0, v2

    goto :goto_0

    :cond_1
    move v0, v3

    .line 257
    :goto_0
    iget-object v1, p0, Lru/stalker/cop/GameActivity$2;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {v1}, Lru/stalker/cop/GameActivity;->-$$Nest$fgetlayoutChip(Lru/stalker/cop/GameActivity;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->getVisibility()I

    move-result v1

    if-nez v1, :cond_2

    goto :goto_1

    :cond_2
    move v2, v3

    :goto_1
    if-eq v0, v2, :cond_4

    .line 259
    iget-object v1, p0, Lru/stalker/cop/GameActivity$2;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {v1}, Lru/stalker/cop/GameActivity;->-$$Nest$fgetlayoutChip(Lru/stalker/cop/GameActivity;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/LinearLayout;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    if-eqz v0, :cond_3

    .line 261
    iget-object v1, p0, Lru/stalker/cop/GameActivity$2;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {v1}, Lru/stalker/cop/GameActivity;->-$$Nest$fgetlayoutChip(Lru/stalker/cop/GameActivity;)Landroid/widget/LinearLayout;

    move-result-object v1

    invoke-virtual {v1, v3}, Landroid/widget/LinearLayout;->setVisibility(I)V

    .line 262
    iget-object v1, p0, Lru/stalker/cop/GameActivity$2;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {v1}, Lru/stalker/cop/GameActivity;->-$$Nest$fgetlayoutChip(Lru/stalker/cop/GameActivity;)Landroid/widget/LinearLayout;

    move-result-object v1

    const/4 v2, 0x0

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setAlpha(F)V

    .line 263
    iget-object v1, p0, Lru/stalker/cop/GameActivity$2;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {v1}, Lru/stalker/cop/GameActivity;->-$$Nest$fgetlayoutChip(Lru/stalker/cop/GameActivity;)Landroid/widget/LinearLayout;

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

    goto :goto_2

    .line 264
    :cond_3
    iget-object v1, p0, Lru/stalker/cop/GameActivity$2;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {v1}, Lru/stalker/cop/GameActivity;->-$$Nest$fgetlayoutChip(Lru/stalker/cop/GameActivity;)Landroid/widget/LinearLayout;

    move-result-object v1

    const/16 v2, 0x8

    invoke-virtual {v1, v2}, Landroid/widget/LinearLayout;->setVisibility(I)V

    :cond_4
    :goto_2
    if-eqz v0, :cond_5

    .line 266
    iget-object v0, p0, Lru/stalker/cop/GameActivity$2;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {v0}, Lru/stalker/cop/GameActivity;->-$$Nest$malignChip(Lru/stalker/cop/GameActivity;)V

    .line 267
    :cond_5
    iget-object v0, p0, Lru/stalker/cop/GameActivity$2;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {v0}, Lru/stalker/cop/GameActivity;->-$$Nest$fgetlayoutTick(Lru/stalker/cop/GameActivity;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x190

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :catchall_0
    return-void
.end method
