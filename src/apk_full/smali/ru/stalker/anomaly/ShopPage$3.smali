.class Lru/stalker/anomaly/ShopPage$3;
.super Ljava/lang/Object;
.source "ShopPage.java"

# interfaces
.implements Lru/stalker/anomaly/GameDownload$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/ShopPage;->downloadThen(Lru/stalker/anomaly/ShopPacks$Pack;Landroid/widget/TextView;Ljava/lang/Runnable;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/anomaly/ShopPage;

.field final synthetic val$button:Landroid/widget/TextView;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/ShopPage;Landroid/widget/TextView;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 1280
    iput-object p1, p0, Lru/stalker/anomaly/ShopPage$3;->this$0:Lru/stalker/anomaly/ShopPage;

    iput-object p2, p0, Lru/stalker/anomaly/ShopPage$3;->val$button:Landroid/widget/TextView;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static synthetic lambda$onProgress$0(Landroid/widget/TextView;I)V
    .locals 2

    .line 1284
    new-instance v0, Ljava/lang/StringBuilder;

    const-string v1, "\u0417\u0410\u0413\u0420\u0423\u0417\u041a\u0410 "

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " %"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {p0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method


# virtual methods
.method public onProgress(Ljava/lang/String;JJ)V
    .locals 2

    const-wide/16 v0, 0x0

    cmp-long p1, p4, v0

    if-lez p1, :cond_0

    const-wide/16 v0, 0x64

    mul-long/2addr p2, v0

    .line 1283
    div-long/2addr p2, p4

    const-wide/16 p4, 0x63

    invoke-static {p4, p5, p2, p3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p1

    long-to-int p1, p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 1284
    :goto_0
    iget-object p2, p0, Lru/stalker/anomaly/ShopPage$3;->this$0:Lru/stalker/anomaly/ShopPage;

    invoke-static {p2}, Lru/stalker/anomaly/ShopPage;->-$$Nest$fgetui(Lru/stalker/anomaly/ShopPage;)Landroid/os/Handler;

    move-result-object p2

    iget-object p3, p0, Lru/stalker/anomaly/ShopPage$3;->val$button:Landroid/widget/TextView;

    new-instance p4, Lru/stalker/anomaly/ShopPage$3$$ExternalSyntheticLambda0;

    invoke-direct {p4, p3, p1}, Lru/stalker/anomaly/ShopPage$3$$ExternalSyntheticLambda0;-><init>(Landroid/widget/TextView;I)V

    invoke-virtual {p2, p4}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method public onStatus(Ljava/lang/String;)V
    .locals 0

    return-void
.end method
