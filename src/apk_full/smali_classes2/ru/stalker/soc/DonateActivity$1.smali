.class Lru/stalker/soc/DonateActivity$1;
.super Ljava/lang/Object;
.source "DonateActivity.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/soc/DonateActivity;->fitForm()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/soc/DonateActivity;

.field final synthetic val$f:Landroid/view/View;


# direct methods
.method constructor <init>(Lru/stalker/soc/DonateActivity;Landroid/view/View;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 247
    iput-object p1, p0, Lru/stalker/soc/DonateActivity$1;->this$0:Lru/stalker/soc/DonateActivity;

    iput-object p2, p0, Lru/stalker/soc/DonateActivity$1;->val$f:Landroid/view/View;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGlobalLayout()V
    .locals 4

    .line 249
    iget-object v0, p0, Lru/stalker/soc/DonateActivity$1;->val$f:Landroid/view/View;

    check-cast v0, Landroid/widget/LinearLayout;

    invoke-static {v0}, Lru/stalker/soc/DonateActivity;->contentHeight(Landroid/widget/LinearLayout;)I

    move-result v0

    iget-object v1, p0, Lru/stalker/soc/DonateActivity$1;->this$0:Lru/stalker/soc/DonateActivity;

    invoke-static {v1}, Lru/stalker/soc/DonateActivity;->-$$Nest$fgetformScroll(Lru/stalker/soc/DonateActivity;)Landroid/widget/ScrollView;

    move-result-object v1

    invoke-virtual {v1}, Landroid/widget/ScrollView;->getHeight()I

    move-result v1

    .line 250
    iget-object v2, p0, Lru/stalker/soc/DonateActivity$1;->val$f:Landroid/view/View;

    iget-object v3, p0, Lru/stalker/soc/DonateActivity$1;->this$0:Lru/stalker/soc/DonateActivity;

    invoke-static {v3}, Lru/stalker/soc/DonateActivity;->-$$Nest$fgetform(Lru/stalker/soc/DonateActivity;)Landroid/widget/LinearLayout;

    move-result-object v3

    if-ne v2, v3, :cond_1

    if-lez v1, :cond_1

    if-gtz v0, :cond_0

    goto :goto_0

    .line 251
    :cond_0
    iget-object v2, p0, Lru/stalker/soc/DonateActivity$1;->val$f:Landroid/view/View;

    invoke-virtual {v2}, Landroid/view/View;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v2

    invoke-virtual {v2, p0}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 252
    iget-object v2, p0, Lru/stalker/soc/DonateActivity$1;->this$0:Lru/stalker/soc/DonateActivity;

    invoke-static {v2}, Lru/stalker/soc/DonateActivity;->-$$Nest$fgetkForm(Lru/stalker/soc/DonateActivity;)F

    move-result v2

    iget-object v3, p0, Lru/stalker/soc/DonateActivity$1;->this$0:Lru/stalker/soc/DonateActivity;

    invoke-static {v3}, Lru/stalker/soc/DonateActivity;->-$$Nest$fgetkBoard(Lru/stalker/soc/DonateActivity;)F

    move-result v3

    invoke-static {v0, v1, v2, v3}, Lru/stalker/soc/DonateActivity;->fitPanel(IIFF)F

    move-result v0

    .line 253
    iget-object v1, p0, Lru/stalker/soc/DonateActivity$1;->this$0:Lru/stalker/soc/DonateActivity;

    invoke-static {v1}, Lru/stalker/soc/DonateActivity;->-$$Nest$fgetkForm(Lru/stalker/soc/DonateActivity;)F

    move-result v1

    cmpl-float v1, v0, v1

    if-eqz v1, :cond_1

    iget-object v1, p0, Lru/stalker/soc/DonateActivity$1;->this$0:Lru/stalker/soc/DonateActivity;

    invoke-static {v1}, Lru/stalker/soc/DonateActivity;->-$$Nest$fgetrefits(Lru/stalker/soc/DonateActivity;)I

    move-result v1

    const/4 v2, 0x4

    if-ge v1, v2, :cond_1

    .line 254
    iget-object v1, p0, Lru/stalker/soc/DonateActivity$1;->this$0:Lru/stalker/soc/DonateActivity;

    invoke-static {v1}, Lru/stalker/soc/DonateActivity;->-$$Nest$fgetrefits(Lru/stalker/soc/DonateActivity;)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-static {v1, v2}, Lru/stalker/soc/DonateActivity;->-$$Nest$fputrefits(Lru/stalker/soc/DonateActivity;I)V

    .line 255
    iget-object v1, p0, Lru/stalker/soc/DonateActivity$1;->this$0:Lru/stalker/soc/DonateActivity;

    invoke-static {v1, v0}, Lru/stalker/soc/DonateActivity;->-$$Nest$fputkForm(Lru/stalker/soc/DonateActivity;F)V

    .line 256
    iget-object v0, p0, Lru/stalker/soc/DonateActivity$1;->this$0:Lru/stalker/soc/DonateActivity;

    invoke-static {v0}, Lru/stalker/soc/DonateActivity;->-$$Nest$mbuild(Lru/stalker/soc/DonateActivity;)V

    :cond_1
    :goto_0
    return-void
.end method
