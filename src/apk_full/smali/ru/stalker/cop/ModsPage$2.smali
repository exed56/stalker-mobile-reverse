.class Lru/stalker/cop/ModsPage$2;
.super Landroid/view/GestureDetector$SimpleOnGestureListener;
.source "ModsPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/cop/ModsPage;->gallery(Lru/stalker/cop/ModDownload$Mod;)Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/cop/ModsPage;

.field final synthetic val$shots:Ljava/util/List;

.field final synthetic val$show:[Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lru/stalker/cop/ModsPage;Ljava/util/List;[Ljava/lang/Runnable;)V
    .locals 0

    .line 702
    iput-object p1, p0, Lru/stalker/cop/ModsPage$2;->this$0:Lru/stalker/cop/ModsPage;

    iput-object p2, p0, Lru/stalker/cop/ModsPage$2;->val$shots:Ljava/util/List;

    iput-object p3, p0, Lru/stalker/cop/ModsPage$2;->val$show:[Ljava/lang/Runnable;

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

    .line 711
    invoke-static {p3}, Ljava/lang/Math;->abs(F)F

    move-result p1

    invoke-static {p4}, Ljava/lang/Math;->abs(F)F

    move-result p2

    cmpg-float p1, p1, p2

    const/4 p2, 0x0

    if-ltz p1, :cond_2

    iget-object p1, p0, Lru/stalker/cop/ModsPage$2;->val$shots:Ljava/util/List;

    invoke-interface {p1}, Ljava/util/List;->size()I

    move-result p1

    const/4 p4, 0x2

    if-ge p1, p4, :cond_0

    goto :goto_1

    .line 712
    :cond_0
    iget-object p1, p0, Lru/stalker/cop/ModsPage$2;->this$0:Lru/stalker/cop/ModsPage;

    invoke-static {p1}, Lru/stalker/cop/ModsPage;->-$$Nest$fgetshot(Lru/stalker/cop/ModsPage;)I

    move-result p4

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

    invoke-static {p1, p4}, Lru/stalker/cop/ModsPage;->-$$Nest$fputshot(Lru/stalker/cop/ModsPage;I)V

    .line 713
    iget-object p1, p0, Lru/stalker/cop/ModsPage$2;->val$show:[Ljava/lang/Runnable;

    aget-object p1, p1, p2

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    return v0

    :cond_2
    :goto_1
    return p2
.end method

.method public onSingleTapUp(Landroid/view/MotionEvent;)Z
    .locals 1

    .line 706
    iget-object p1, p0, Lru/stalker/cop/ModsPage$2;->this$0:Lru/stalker/cop/ModsPage;

    iget-object v0, p0, Lru/stalker/cop/ModsPage$2;->val$shots:Ljava/util/List;

    invoke-static {p1, v0}, Lru/stalker/cop/ModsPage;->-$$Nest$mfullscreen(Lru/stalker/cop/ModsPage;Ljava/util/List;)V

    const/4 p1, 0x1

    return p1
.end method
