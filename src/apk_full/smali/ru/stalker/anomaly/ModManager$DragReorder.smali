.class final Lru/stalker/anomaly/ModManager$DragReorder;
.super Ljava/lang/Object;
.source "ModManager.java"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ModManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "DragReorder"
.end annotation


# instance fields
.field final card:Landroid/view/View;

.field final cards:Landroid/widget/LinearLayout;

.field dragging:Z

.field final l:Lru/stalker/anomaly/ModLibrary;

.field lastY:F

.field final m:Lru/stalker/anomaly/ModLibrary$Mod;

.field offset:F

.field final scroll:Landroid/widget/ScrollView;

.field final synthetic this$0:Lru/stalker/anomaly/ModManager;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/ModManager;Lru/stalker/anomaly/ModLibrary;Lru/stalker/anomaly/ModLibrary$Mod;Landroid/view/View;Landroid/widget/LinearLayout;Landroid/widget/ScrollView;)V
    .locals 0

    .line 691
    iput-object p1, p0, Lru/stalker/anomaly/ModManager$DragReorder;->this$0:Lru/stalker/anomaly/ModManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 692
    iput-object p2, p0, Lru/stalker/anomaly/ModManager$DragReorder;->l:Lru/stalker/anomaly/ModLibrary;

    .line 693
    iput-object p3, p0, Lru/stalker/anomaly/ModManager$DragReorder;->m:Lru/stalker/anomaly/ModLibrary$Mod;

    .line 694
    iput-object p4, p0, Lru/stalker/anomaly/ModManager$DragReorder;->card:Landroid/view/View;

    .line 695
    iput-object p5, p0, Lru/stalker/anomaly/ModManager$DragReorder;->cards:Landroid/widget/LinearLayout;

    .line 696
    iput-object p6, p0, Lru/stalker/anomaly/ModManager$DragReorder;->scroll:Landroid/widget/ScrollView;

    return-void
.end method


# virtual methods
.method public onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 6

    .line 700
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    const/4 v0, 0x0

    const/4 v1, 0x1

    if-eqz p1, :cond_7

    const/4 v2, 0x0

    if-eq p1, v1, :cond_4

    const/4 v3, 0x2

    if-eq p1, v3, :cond_0

    const/4 p2, 0x3

    if-eq p1, p2, :cond_4

    return v2

    .line 710
    :cond_0
    iget-boolean p1, p0, Lru/stalker/anomaly/ModManager$DragReorder;->dragging:Z

    if-nez p1, :cond_1

    return v2

    .line 711
    :cond_1
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iget v2, p0, Lru/stalker/anomaly/ModManager$DragReorder;->lastY:F

    sub-float/2addr p1, v2

    .line 712
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p2

    iput p2, p0, Lru/stalker/anomaly/ModManager$DragReorder;->lastY:F

    .line 713
    iget p2, p0, Lru/stalker/anomaly/ModManager$DragReorder;->offset:F

    add-float/2addr p2, p1

    iput p2, p0, Lru/stalker/anomaly/ModManager$DragReorder;->offset:F

    .line 714
    iget-object p1, p0, Lru/stalker/anomaly/ModManager$DragReorder;->card:Landroid/view/View;

    invoke-virtual {p1, p2}, Landroid/view/View;->setTranslationY(F)V

    .line 715
    iget-object p1, p0, Lru/stalker/anomaly/ModManager$DragReorder;->cards:Landroid/widget/LinearLayout;

    iget-object p2, p0, Lru/stalker/anomaly/ModManager$DragReorder;->card:Landroid/view/View;

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->indexOfChild(Landroid/view/View;)I

    move-result p1

    .line 717
    iget p2, p0, Lru/stalker/anomaly/ModManager$DragReorder;->offset:F

    cmpl-float p2, p2, v0

    const/high16 v2, 0x41000000    # 8.0f

    const/high16 v3, 0x40800000    # 4.0f

    const/high16 v4, 0x40000000    # 2.0f

    if-lez p2, :cond_2

    iget-object p2, p0, Lru/stalker/anomaly/ModManager$DragReorder;->cards:Landroid/widget/LinearLayout;

    invoke-virtual {p2}, Landroid/widget/LinearLayout;->getChildCount()I

    move-result p2

    sub-int/2addr p2, v1

    if-ge p1, p2, :cond_2

    .line 718
    iget-object p2, p0, Lru/stalker/anomaly/ModManager$DragReorder;->cards:Landroid/widget/LinearLayout;

    add-int/2addr p1, v1

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p2

    .line 719
    iget v0, p0, Lru/stalker/anomaly/ModManager$DragReorder;->offset:F

    invoke-virtual {p2}, Landroid/view/View;->getHeight()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v5, v4

    iget-object v4, p0, Lru/stalker/anomaly/ModManager$DragReorder;->this$0:Lru/stalker/anomaly/ModManager;

    invoke-static {v4}, Lru/stalker/anomaly/ModManager;->-$$Nest$fgetui(Lru/stalker/anomaly/ModManager;)Lru/stalker/anomaly/ModsPage;

    move-result-object v4

    invoke-virtual {v4, v3}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v5, v3

    cmpl-float v0, v0, v5

    if-lez v0, :cond_3

    .line 720
    invoke-virtual {p2}, Landroid/view/View;->getHeight()I

    move-result p2

    iget-object v0, p0, Lru/stalker/anomaly/ModManager$DragReorder;->this$0:Lru/stalker/anomaly/ModManager;

    invoke-static {v0}, Lru/stalker/anomaly/ModManager;->-$$Nest$fgetui(Lru/stalker/anomaly/ModManager;)Lru/stalker/anomaly/ModsPage;

    move-result-object v0

    invoke-virtual {v0, v2}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v0

    add-int/2addr p2, v0

    int-to-float p2, p2

    .line 721
    iget-object v0, p0, Lru/stalker/anomaly/ModManager$DragReorder;->cards:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lru/stalker/anomaly/ModManager$DragReorder;->card:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 722
    iget-object v0, p0, Lru/stalker/anomaly/ModManager$DragReorder;->cards:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lru/stalker/anomaly/ModManager$DragReorder;->card:Landroid/view/View;

    invoke-virtual {v0, v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V

    .line 723
    iget p1, p0, Lru/stalker/anomaly/ModManager$DragReorder;->offset:F

    sub-float/2addr p1, p2

    iput p1, p0, Lru/stalker/anomaly/ModManager$DragReorder;->offset:F

    .line 724
    iget-object p2, p0, Lru/stalker/anomaly/ModManager$DragReorder;->card:Landroid/view/View;

    invoke-virtual {p2, p1}, Landroid/view/View;->setTranslationY(F)V

    goto :goto_0

    .line 726
    :cond_2
    iget p2, p0, Lru/stalker/anomaly/ModManager$DragReorder;->offset:F

    cmpg-float p2, p2, v0

    if-gez p2, :cond_3

    if-lez p1, :cond_3

    .line 727
    iget-object p2, p0, Lru/stalker/anomaly/ModManager$DragReorder;->cards:Landroid/widget/LinearLayout;

    sub-int/2addr p1, v1

    invoke-virtual {p2, p1}, Landroid/widget/LinearLayout;->getChildAt(I)Landroid/view/View;

    move-result-object p2

    .line 728
    iget v0, p0, Lru/stalker/anomaly/ModManager$DragReorder;->offset:F

    neg-float v0, v0

    invoke-virtual {p2}, Landroid/view/View;->getHeight()I

    move-result v5

    int-to-float v5, v5

    div-float/2addr v5, v4

    iget-object v4, p0, Lru/stalker/anomaly/ModManager$DragReorder;->this$0:Lru/stalker/anomaly/ModManager;

    invoke-static {v4}, Lru/stalker/anomaly/ModManager;->-$$Nest$fgetui(Lru/stalker/anomaly/ModManager;)Lru/stalker/anomaly/ModsPage;

    move-result-object v4

    invoke-virtual {v4, v3}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v3

    int-to-float v3, v3

    add-float/2addr v5, v3

    cmpl-float v0, v0, v5

    if-lez v0, :cond_3

    .line 729
    invoke-virtual {p2}, Landroid/view/View;->getHeight()I

    move-result p2

    iget-object v0, p0, Lru/stalker/anomaly/ModManager$DragReorder;->this$0:Lru/stalker/anomaly/ModManager;

    invoke-static {v0}, Lru/stalker/anomaly/ModManager;->-$$Nest$fgetui(Lru/stalker/anomaly/ModManager;)Lru/stalker/anomaly/ModsPage;

    move-result-object v0

    invoke-virtual {v0, v2}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result v0

    add-int/2addr p2, v0

    int-to-float p2, p2

    .line 730
    iget-object v0, p0, Lru/stalker/anomaly/ModManager$DragReorder;->cards:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lru/stalker/anomaly/ModManager$DragReorder;->card:Landroid/view/View;

    invoke-virtual {v0, v2}, Landroid/widget/LinearLayout;->removeView(Landroid/view/View;)V

    .line 731
    iget-object v0, p0, Lru/stalker/anomaly/ModManager$DragReorder;->cards:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lru/stalker/anomaly/ModManager$DragReorder;->card:Landroid/view/View;

    invoke-virtual {v0, v2, p1}, Landroid/widget/LinearLayout;->addView(Landroid/view/View;I)V

    .line 732
    iget p1, p0, Lru/stalker/anomaly/ModManager$DragReorder;->offset:F

    add-float/2addr p1, p2

    iput p1, p0, Lru/stalker/anomaly/ModManager$DragReorder;->offset:F

    .line 733
    iget-object p2, p0, Lru/stalker/anomaly/ModManager$DragReorder;->card:Landroid/view/View;

    invoke-virtual {p2, p1}, Landroid/view/View;->setTranslationY(F)V

    :cond_3
    :goto_0
    return v1

    .line 740
    :cond_4
    iget-boolean p1, p0, Lru/stalker/anomaly/ModManager$DragReorder;->dragging:Z

    if-nez p1, :cond_5

    return v2

    .line 741
    :cond_5
    iput-boolean v2, p0, Lru/stalker/anomaly/ModManager$DragReorder;->dragging:Z

    .line 742
    iget-object p1, p0, Lru/stalker/anomaly/ModManager$DragReorder;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {p1, v2}, Landroid/widget/ScrollView;->requestDisallowInterceptTouchEvent(Z)V

    .line 743
    iget-object p1, p0, Lru/stalker/anomaly/ModManager$DragReorder;->card:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, v0}, Landroid/view/ViewPropertyAnimator;->translationY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const/high16 p2, 0x3f800000    # 1.0f

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v2, 0x8c

    invoke-virtual {p1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 744
    iget-object p1, p0, Lru/stalker/anomaly/ModManager$DragReorder;->card:Landroid/view/View;

    invoke-virtual {p1, v0}, Landroid/view/View;->setElevation(F)V

    .line 745
    iget-object p1, p0, Lru/stalker/anomaly/ModManager$DragReorder;->cards:Landroid/widget/LinearLayout;

    iget-object p2, p0, Lru/stalker/anomaly/ModManager$DragReorder;->card:Landroid/view/View;

    invoke-virtual {p1, p2}, Landroid/widget/LinearLayout;->indexOfChild(Landroid/view/View;)I

    move-result p1

    .line 746
    iget-object p2, p0, Lru/stalker/anomaly/ModManager$DragReorder;->l:Lru/stalker/anomaly/ModLibrary;

    iget-object p2, p2, Lru/stalker/anomaly/ModLibrary;->mods:Ljava/util/List;

    iget-object v0, p0, Lru/stalker/anomaly/ModManager$DragReorder;->m:Lru/stalker/anomaly/ModLibrary$Mod;

    invoke-interface {p2, v0}, Ljava/util/List;->indexOf(Ljava/lang/Object;)I

    move-result p2

    if-eq p1, p2, :cond_6

    iget-object p2, p0, Lru/stalker/anomaly/ModManager$DragReorder;->this$0:Lru/stalker/anomaly/ModManager;

    iget-object v0, p0, Lru/stalker/anomaly/ModManager$DragReorder;->l:Lru/stalker/anomaly/ModLibrary;

    iget-object v2, p0, Lru/stalker/anomaly/ModManager$DragReorder;->m:Lru/stalker/anomaly/ModLibrary$Mod;

    invoke-static {p2, v0, v2, p1}, Lru/stalker/anomaly/ModManager;->-$$Nest$mmove(Lru/stalker/anomaly/ModManager;Lru/stalker/anomaly/ModLibrary;Lru/stalker/anomaly/ModLibrary$Mod;I)V

    :cond_6
    return v1

    .line 702
    :cond_7
    iput-boolean v1, p0, Lru/stalker/anomaly/ModManager$DragReorder;->dragging:Z

    .line 703
    invoke-virtual {p2}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lru/stalker/anomaly/ModManager$DragReorder;->lastY:F

    .line 704
    iput v0, p0, Lru/stalker/anomaly/ModManager$DragReorder;->offset:F

    .line 705
    iget-object p1, p0, Lru/stalker/anomaly/ModManager$DragReorder;->scroll:Landroid/widget/ScrollView;

    invoke-virtual {p1, v1}, Landroid/widget/ScrollView;->requestDisallowInterceptTouchEvent(Z)V

    .line 706
    iget-object p1, p0, Lru/stalker/anomaly/ModManager$DragReorder;->card:Landroid/view/View;

    iget-object p2, p0, Lru/stalker/anomaly/ModManager$DragReorder;->this$0:Lru/stalker/anomaly/ModManager;

    invoke-static {p2}, Lru/stalker/anomaly/ModManager;->-$$Nest$fgetui(Lru/stalker/anomaly/ModManager;)Lru/stalker/anomaly/ModsPage;

    move-result-object p2

    const/high16 v0, 0x41600000    # 14.0f

    invoke-virtual {p2, v0}, Lru/stalker/anomaly/ModsPage;->px(F)I

    move-result p2

    int-to-float p2, p2

    invoke-virtual {p1, p2}, Landroid/view/View;->setElevation(F)V

    .line 707
    iget-object p1, p0, Lru/stalker/anomaly/ModManager$DragReorder;->card:Landroid/view/View;

    invoke-virtual {p1}, Landroid/view/View;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const p2, 0x3f81eb85    # 1.015f

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->scaleX(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1, p2}, Landroid/view/ViewPropertyAnimator;->scaleY(F)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    const-wide/16 v2, 0x78

    invoke-virtual {p1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/ViewPropertyAnimator;->start()V

    return v1
.end method
