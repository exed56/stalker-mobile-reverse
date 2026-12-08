.class Lru/stalker/anomaly/ModsPage$5;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "ModsPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/ModsPage;->fullscreen(Ljava/util/List;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/anomaly/ModsPage;

.field final synthetic val$at:[I

.field final synthetic val$d:Landroid/app/Dialog;

.field final synthetic val$img:Landroid/widget/ImageView;

.field final synthetic val$show:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/ModsPage;Landroid/widget/ImageView;[ILandroid/app/Dialog;Ljava/lang/Runnable;)V
    .locals 0

    .line 960
    iput-object p1, p0, Lru/stalker/anomaly/ModsPage$5;->this$0:Lru/stalker/anomaly/ModsPage;

    iput-object p2, p0, Lru/stalker/anomaly/ModsPage$5;->val$img:Landroid/widget/ImageView;

    iput-object p3, p0, Lru/stalker/anomaly/ModsPage$5;->val$at:[I

    iput-object p4, p0, Lru/stalker/anomaly/ModsPage$5;->val$d:Landroid/app/Dialog;

    iput-object p5, p0, Lru/stalker/anomaly/ModsPage$5;->val$show:Ljava/lang/Runnable;

    invoke-direct {p0}, Landroid/view/GestureDetector$SimpleOnGestureListener;-><init>()V

    return-void
.end method


# virtual methods
.method public onDown(Landroid/view/MotionEvent;)Z
    .locals 0

    const/4 p1, 0x1

    return p1
.end method

.method public onFling(Landroid/view/MotionEvent;Landroid/view/MotionEvent;FF)Z
    .locals 1

    .line 976
    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p1

    invoke-static {p4}, Ljava/lang/Math;->abs(F)F

    move-result p2

    cmpg-float p1, p1, p2

    const/4 p2, 0x0

    if-gez p1, :cond_0

    return p2

    .line 977
    :cond_0
    iget-object p1, p0, Lru/stalker/anomaly/ModsPage$5;->val$at:[I

    aget p4, p1, p2

    const/4 v0, 0x0

    cmpg-float p3, p3, v0

    const/4 v0, 0x1

    if-gez p3, :cond_1

    move p3, v0

    goto :goto_0

    :cond_1
    const/4 p3, -0x1

    :goto_0
    add-int/2addr p4, p3

    aput p4, p1, p2

    .line 978
    iget-object p1, p0, Lru/stalker/anomaly/ModsPage$5;->val$show:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return v0
.end method

.method public onSingleTapUp(Landroid/view/MotionEvent;)Z
    .locals 3

    .line 964
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result p1

    iget-object v0, p0, Lru/stalker/anomaly/ModsPage$5;->val$img:Landroid/widget/ImageView;

    invoke-virtual {v0}, Landroid/widget/ImageView;->getWidth()I

    move-result v0

    const/4 v1, 0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    int-to-float v0, v0

    div-float/2addr p1, v0

    const/high16 v0, 0x3e800000    # 0.25f

    cmpg-float v0, p1, v0

    const/4 v2, 0x0

    if-gez v0, :cond_0

    .line 965
    iget-object p1, p0, Lru/stalker/anomaly/ModsPage$5;->val$at:[I

    aget v0, p1, v2

    sub-int/2addr v0, v1

    aput v0, p1, v2

    goto :goto_0

    :cond_0
    const/high16 v0, 0x3f400000    # 0.75f

    cmpl-float p1, p1, v0

    if-lez p1, :cond_1

    .line 966
    iget-object p1, p0, Lru/stalker/anomaly/ModsPage$5;->val$at:[I

    aget v0, p1, v2

    add-int/2addr v0, v1

    aput v0, p1, v2

    .line 971
    :goto_0
    iget-object p1, p0, Lru/stalker/anomaly/ModsPage$5;->val$show:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return v1

    .line 968
    :cond_1
    iget-object p1, p0, Lru/stalker/anomaly/ModsPage$5;->val$d:Landroid/app/Dialog;

    invoke-virtual {p1}, Landroid/app/Dialog;->dismiss()V

    return v1
.end method
