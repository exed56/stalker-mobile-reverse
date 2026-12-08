.class Lru/stalker/anomaly/ModsPage$3;
.super Ljava/lang/Object;
.source "ModsPage.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/ModsPage;->catalog()Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/anomaly/ModsPage;

.field final synthetic val$list:Ljava/util/List;

.field final synthetic val$results:Landroid/widget/LinearLayout;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/ModsPage;Landroid/widget/LinearLayout;Ljava/util/List;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 497
    iput-object p1, p0, Lru/stalker/anomaly/ModsPage$3;->this$0:Lru/stalker/anomaly/ModsPage;

    iput-object p2, p0, Lru/stalker/anomaly/ModsPage$3;->val$results:Landroid/widget/LinearLayout;

    iput-object p3, p0, Lru/stalker/anomaly/ModsPage$3;->val$list:Ljava/util/List;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 2

    .line 501
    iget-object v0, p0, Lru/stalker/anomaly/ModsPage$3;->this$0:Lru/stalker/anomaly/ModsPage;

    invoke-virtual {p1}, Ljava/lang/Object;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-static {v0, p1}, Lru/stalker/anomaly/ModsPage;->-$$Nest$fputsearchQuery(Lru/stalker/anomaly/ModsPage;Ljava/lang/String;)V

    .line 502
    iget-object p1, p0, Lru/stalker/anomaly/ModsPage$3;->val$results:Landroid/widget/LinearLayout;

    invoke-virtual {p1}, Landroid/widget/LinearLayout;->removeAllViews()V

    .line 503
    iget-object p1, p0, Lru/stalker/anomaly/ModsPage$3;->this$0:Lru/stalker/anomaly/ModsPage;

    iget-object v0, p0, Lru/stalker/anomaly/ModsPage$3;->val$results:Landroid/widget/LinearLayout;

    iget-object v1, p0, Lru/stalker/anomaly/ModsPage$3;->val$list:Ljava/util/List;

    invoke-static {p1, v0, v1}, Lru/stalker/anomaly/ModsPage;->-$$Nest$mfillCatalog(Lru/stalker/anomaly/ModsPage;Landroid/widget/LinearLayout;Ljava/util/List;)V

    return-void
.end method

.method public beforeTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method

.method public onTextChanged(Ljava/lang/CharSequence;III)V
    .locals 0

    return-void
.end method
