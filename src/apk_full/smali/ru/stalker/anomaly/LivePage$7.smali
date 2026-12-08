.class Lru/stalker/anomaly/LivePage$7;
.super Ljava/lang/Object;
.source "LivePage.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/LivePage;->fit(Landroid/widget/TextView;F)Landroid/widget/TextView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/anomaly/LivePage;

.field final synthetic val$fitNow:Ljava/lang/Runnable;

.field final synthetic val$t:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/LivePage;Landroid/widget/TextView;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 3879
    iput-object p1, p0, Lru/stalker/anomaly/LivePage$7;->this$0:Lru/stalker/anomaly/LivePage;

    iput-object p2, p0, Lru/stalker/anomaly/LivePage$7;->val$t:Landroid/widget/TextView;

    iput-object p3, p0, Lru/stalker/anomaly/LivePage$7;->val$fitNow:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 1

    .line 3882
    iget-object p1, p0, Lru/stalker/anomaly/LivePage$7;->val$t:Landroid/widget/TextView;

    iget-object v0, p0, Lru/stalker/anomaly/LivePage$7;->val$fitNow:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/widget/TextView;->post(Ljava/lang/Runnable;)Z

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
