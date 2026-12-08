.class Lru/stalker/anomaly/SocialPage$25;
.super Ljava/lang/Object;
.source "SocialPage.java"

# interfaces
.implements Landroid/view/View$OnLayoutChangeListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/SocialPage;->renderChat(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/anomaly/SocialPage;

.field final synthetic val$atBottom:Z

.field final synthetic val$mode:I

.field final synthetic val$oldH:I

.field final synthetic val$oldY:I


# direct methods
.method constructor <init>(Lru/stalker/anomaly/SocialPage;IIIZ)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 8901
    iput-object p1, p0, Lru/stalker/anomaly/SocialPage$25;->this$0:Lru/stalker/anomaly/SocialPage;

    iput p2, p0, Lru/stalker/anomaly/SocialPage$25;->val$mode:I

    iput p3, p0, Lru/stalker/anomaly/SocialPage$25;->val$oldH:I

    iput p4, p0, Lru/stalker/anomaly/SocialPage$25;->val$oldY:I

    iput-boolean p5, p0, Lru/stalker/anomaly/SocialPage$25;->val$atBottom:Z

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$onLayoutChange$0$ru-stalker-anomaly-SocialPage$25(I)V
    .locals 2

    .line 8908
    iget-object v0, p0, Lru/stalker/anomaly/SocialPage$25;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {v0}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgetchatScroll(Lru/stalker/anomaly/SocialPage;)Landroid/widget/ScrollView;

    move-result-object v0

    const/4 v1, 0x0

    invoke-virtual {v0, v1, p1}, Landroid/widget/ScrollView;->smoothScrollTo(II)V

    return-void
.end method

.method public onLayoutChange(Landroid/view/View;IIIIIIII)V
    .locals 0

    .line 8903
    invoke-virtual {p1, p0}, Landroid/view/View;->removeOnLayoutChangeListener(Landroid/view/View$OnLayoutChangeListener;)V

    sub-int/2addr p5, p3

    .line 8904
    iget-object p1, p0, Lru/stalker/anomaly/SocialPage$25;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {p1}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgetchatScroll(Lru/stalker/anomaly/SocialPage;)Landroid/widget/ScrollView;

    move-result-object p1

    invoke-virtual {p1}, Landroid/widget/ScrollView;->getHeight()I

    move-result p1

    .line 8905
    iget p2, p0, Lru/stalker/anomaly/SocialPage$25;->val$mode:I

    const/4 p3, 0x2

    const/4 p4, 0x0

    if-ne p2, p3, :cond_0

    iget-object p1, p0, Lru/stalker/anomaly/SocialPage$25;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {p1}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgetchatScroll(Lru/stalker/anomaly/SocialPage;)Landroid/widget/ScrollView;

    move-result-object p1

    iget p2, p0, Lru/stalker/anomaly/SocialPage$25;->val$oldH:I

    sub-int/2addr p5, p2

    iget p2, p0, Lru/stalker/anomaly/SocialPage$25;->val$oldY:I

    add-int/2addr p5, p2

    invoke-static {p4, p5}, Ljava/lang/Math;->max(II)I

    move-result p2

    invoke-virtual {p1, p4, p2}, Landroid/widget/ScrollView;->scrollTo(II)V

    return-void

    :cond_0
    const/4 p3, 0x3

    if-ne p2, p3, :cond_1

    .line 8906
    iget-object p2, p0, Lru/stalker/anomaly/SocialPage$25;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {p2}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgetchatScroll(Lru/stalker/anomaly/SocialPage;)Landroid/widget/ScrollView;

    move-result-object p2

    iget p3, p0, Lru/stalker/anomaly/SocialPage$25;->val$oldY:I

    sub-int/2addr p5, p1

    invoke-static {p4, p5}, Ljava/lang/Math;->max(II)I

    move-result p1

    invoke-static {p3, p1}, Ljava/lang/Math;->min(II)I

    move-result p1

    invoke-virtual {p2, p4, p1}, Landroid/widget/ScrollView;->scrollTo(II)V

    return-void

    :cond_1
    if-nez p2, :cond_2

    .line 8907
    iget-object p1, p0, Lru/stalker/anomaly/SocialPage$25;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {p1}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgetchatScroll(Lru/stalker/anomaly/SocialPage;)Landroid/widget/ScrollView;

    move-result-object p1

    invoke-virtual {p1, p4, p5}, Landroid/widget/ScrollView;->scrollTo(II)V

    return-void

    .line 8908
    :cond_2
    iget-boolean p1, p0, Lru/stalker/anomaly/SocialPage$25;->val$atBottom:Z

    if-eqz p1, :cond_3

    iget-object p1, p0, Lru/stalker/anomaly/SocialPage$25;->this$0:Lru/stalker/anomaly/SocialPage;

    invoke-static {p1}, Lru/stalker/anomaly/SocialPage;->-$$Nest$fgetchatScroll(Lru/stalker/anomaly/SocialPage;)Landroid/widget/ScrollView;

    move-result-object p1

    new-instance p2, Lru/stalker/anomaly/SocialPage$25$$ExternalSyntheticLambda0;

    invoke-direct {p2, p0, p5}, Lru/stalker/anomaly/SocialPage$25$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/SocialPage$25;I)V

    invoke-virtual {p1, p2}, Landroid/widget/ScrollView;->post(Ljava/lang/Runnable;)Z

    :cond_3
    return-void
.end method
