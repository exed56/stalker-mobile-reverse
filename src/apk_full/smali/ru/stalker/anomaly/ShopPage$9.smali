.class Lru/stalker/anomaly/ShopPage$9;
.super Ljava/lang/Object;
.source "ShopPage.java"

# interfaces
.implements Landroid/text/TextWatcher;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/ShopPage;->openCustom()V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/anomaly/ShopPage;

.field final synthetic val$update:Ljava/lang/Runnable;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/ShopPage;Ljava/lang/Runnable;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2582
    iput-object p1, p0, Lru/stalker/anomaly/ShopPage$9;->this$0:Lru/stalker/anomaly/ShopPage;

    iput-object p2, p0, Lru/stalker/anomaly/ShopPage$9;->val$update:Ljava/lang/Runnable;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public afterTextChanged(Landroid/text/Editable;)V
    .locals 0

    .line 2585
    iget-object p1, p0, Lru/stalker/anomaly/ShopPage$9;->val$update:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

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
