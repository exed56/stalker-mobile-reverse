.class Lru/stalker/cop/SavesActivity$1;
.super Ljava/lang/Object;
.source "SavesActivity.java"

# interfaces
.implements Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/cop/SavesActivity;->fitPanel()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/cop/SavesActivity;

.field final synthetic val$sh:Lru/stalker/cop/SavesActivity$Shot;


# direct methods
.method constructor <init>(Lru/stalker/cop/SavesActivity;Lru/stalker/cop/SavesActivity$Shot;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 240
    iput-object p1, p0, Lru/stalker/cop/SavesActivity$1;->this$0:Lru/stalker/cop/SavesActivity;

    iput-object p2, p0, Lru/stalker/cop/SavesActivity$1;->val$sh:Lru/stalker/cop/SavesActivity$Shot;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public onGlobalLayout()V
    .locals 5

    .line 242
    iget-object v0, p0, Lru/stalker/cop/SavesActivity$1;->this$0:Lru/stalker/cop/SavesActivity;

    invoke-static {v0}, Lru/stalker/cop/SavesActivity;->-$$Nest$fgetpanelForm(Lru/stalker/cop/SavesActivity;)Landroid/widget/LinearLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/LinearLayout;->getHeight()I

    move-result v0

    iget-object v1, p0, Lru/stalker/cop/SavesActivity$1;->val$sh:Lru/stalker/cop/SavesActivity$Shot;

    invoke-virtual {v1}, Lru/stalker/cop/SavesActivity$Shot;->base()I

    move-result v1

    iget-object v2, p0, Lru/stalker/cop/SavesActivity$1;->val$sh:Lru/stalker/cop/SavesActivity$Shot;

    invoke-virtual {v2}, Lru/stalker/cop/SavesActivity$Shot;->getHeight()I

    move-result v2

    sub-int/2addr v1, v2

    .line 243
    iget-object v2, p0, Lru/stalker/cop/SavesActivity$1;->val$sh:Lru/stalker/cop/SavesActivity$Shot;

    iget-object v3, p0, Lru/stalker/cop/SavesActivity$1;->this$0:Lru/stalker/cop/SavesActivity;

    invoke-static {v3}, Lru/stalker/cop/SavesActivity;->-$$Nest$fgetshot(Lru/stalker/cop/SavesActivity;)Lru/stalker/cop/SavesActivity$Shot;

    move-result-object v3

    if-ne v2, v3, :cond_4

    if-gtz v0, :cond_0

    goto/16 :goto_1

    .line 244
    :cond_0
    iget-object v2, p0, Lru/stalker/cop/SavesActivity$1;->val$sh:Lru/stalker/cop/SavesActivity$Shot;

    invoke-virtual {v2}, Lru/stalker/cop/SavesActivity$Shot;->getViewTreeObserver()Landroid/view/ViewTreeObserver;

    move-result-object v2

    invoke-virtual {v2, p0}, Landroid/view/ViewTreeObserver;->removeOnGlobalLayoutListener(Landroid/view/ViewTreeObserver$OnGlobalLayoutListener;)V

    .line 245
    iget-object v2, p0, Lru/stalker/cop/SavesActivity$1;->this$0:Lru/stalker/cop/SavesActivity;

    invoke-static {v2}, Lru/stalker/cop/SavesActivity;->-$$Nest$fgetrefits(Lru/stalker/cop/SavesActivity;)I

    move-result v2

    const/4 v3, 0x4

    if-lt v2, v3, :cond_1

    goto :goto_1

    :cond_1
    if-lez v1, :cond_2

    add-int/2addr v1, v0

    .line 246
    iget-object v2, p0, Lru/stalker/cop/SavesActivity$1;->this$0:Lru/stalker/cop/SavesActivity;

    invoke-static {v2}, Lru/stalker/cop/SavesActivity;->-$$Nest$fgetkPanel(Lru/stalker/cop/SavesActivity;)F

    move-result v2

    iget-object v3, p0, Lru/stalker/cop/SavesActivity$1;->this$0:Lru/stalker/cop/SavesActivity;

    invoke-static {v3}, Lru/stalker/cop/SavesActivity;->-$$Nest$fgetkList(Lru/stalker/cop/SavesActivity;)F

    move-result v3

    invoke-static {v1, v0, v2, v3}, Lru/stalker/cop/DonateActivity;->fitPanel(IIFF)F

    move-result v0

    goto :goto_0

    .line 247
    :cond_2
    iget-object v2, p0, Lru/stalker/cop/SavesActivity$1;->val$sh:Lru/stalker/cop/SavesActivity$Shot;

    invoke-virtual {v2}, Lru/stalker/cop/SavesActivity$Shot;->base()I

    move-result v2

    neg-int v2, v2

    div-int/2addr v2, v3

    if-ge v1, v2, :cond_3

    iget-object v2, p0, Lru/stalker/cop/SavesActivity$1;->this$0:Lru/stalker/cop/SavesActivity;

    invoke-static {v2}, Lru/stalker/cop/SavesActivity;->-$$Nest$fgetkList(Lru/stalker/cop/SavesActivity;)F

    move-result v2

    const v3, 0x3fa66666    # 1.3f

    mul-float/2addr v2, v3

    const v3, 0x3fb33333    # 1.4f

    invoke-static {v3, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    iget-object v3, p0, Lru/stalker/cop/SavesActivity$1;->this$0:Lru/stalker/cop/SavesActivity;

    invoke-static {v3}, Lru/stalker/cop/SavesActivity;->-$$Nest$fgetkPanel(Lru/stalker/cop/SavesActivity;)F

    move-result v3

    int-to-float v4, v0

    mul-float/2addr v3, v4

    add-int/2addr v0, v1

    int-to-float v0, v0

    div-float/2addr v3, v0

    invoke-static {v2, v3}, Ljava/lang/Math;->min(FF)F

    move-result v0

    goto :goto_0

    :cond_3
    iget-object v0, p0, Lru/stalker/cop/SavesActivity$1;->this$0:Lru/stalker/cop/SavesActivity;

    invoke-static {v0}, Lru/stalker/cop/SavesActivity;->-$$Nest$fgetkPanel(Lru/stalker/cop/SavesActivity;)F

    move-result v0

    .line 248
    :goto_0
    iget-object v1, p0, Lru/stalker/cop/SavesActivity$1;->this$0:Lru/stalker/cop/SavesActivity;

    invoke-static {v1}, Lru/stalker/cop/SavesActivity;->-$$Nest$fgetkPanel(Lru/stalker/cop/SavesActivity;)F

    move-result v1

    sub-float v1, v0, v1

    invoke-static {v1}, Ljava/lang/Math;->abs(F)F

    move-result v1

    const v2, 0x3c23d70a    # 0.01f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_4

    .line 249
    iget-object v1, p0, Lru/stalker/cop/SavesActivity$1;->this$0:Lru/stalker/cop/SavesActivity;

    invoke-static {v1}, Lru/stalker/cop/SavesActivity;->-$$Nest$fgetrefits(Lru/stalker/cop/SavesActivity;)I

    move-result v2

    add-int/lit8 v2, v2, 0x1

    invoke-static {v1, v2}, Lru/stalker/cop/SavesActivity;->-$$Nest$fputrefits(Lru/stalker/cop/SavesActivity;I)V

    .line 250
    iget-object v1, p0, Lru/stalker/cop/SavesActivity$1;->this$0:Lru/stalker/cop/SavesActivity;

    invoke-static {v1, v0}, Lru/stalker/cop/SavesActivity;->-$$Nest$fputkPanel(Lru/stalker/cop/SavesActivity;F)V

    .line 251
    iget-object v0, p0, Lru/stalker/cop/SavesActivity$1;->this$0:Lru/stalker/cop/SavesActivity;

    invoke-static {v0}, Lru/stalker/cop/SavesActivity;->-$$Nest$mbuild(Lru/stalker/cop/SavesActivity;)V

    :cond_4
    :goto_1
    return-void
.end method
