.class Lru/stalker/anomaly/LauncherActivity$12;
.super Ljava/lang/Object;
.source "LauncherActivity.java"

# interfaces
.implements Lru/stalker/anomaly/GameDownload$Listener;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/LauncherActivity;->shopPacksBeforeStart(Ljava/io/File;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/anomaly/LauncherActivity;

.field final synthetic val$p:Lru/stalker/anomaly/ShopPacks$Pack;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/LauncherActivity;Lru/stalker/anomaly/ShopPacks$Pack;)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 2314
    iput-object p1, p0, Lru/stalker/anomaly/LauncherActivity$12;->this$0:Lru/stalker/anomaly/LauncherActivity;

    iput-object p2, p0, Lru/stalker/anomaly/LauncherActivity$12;->val$p:Lru/stalker/anomaly/ShopPacks$Pack;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$onProgress$0$ru-stalker-anomaly-LauncherActivity$12(Lru/stalker/anomaly/ShopPacks$Pack;I)V
    .locals 3

    .line 2318
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$12;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-static {v0}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$fgetstatusText(Lru/stalker/anomaly/LauncherActivity;)Landroid/widget/TextView;

    move-result-object v0

    iget-object p1, p1, Lru/stalker/anomaly/ShopPacks$Pack;->title:Ljava/lang/String;

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u0417\u0430\u0433\u0440\u0443\u0437\u043a\u0430 \u043f\u043e\u043a\u0443\u043f\u043a\u0438: "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string p1, " \u00b7 "

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1, p2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, " %"

    invoke-virtual {v1, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    invoke-virtual {v0, p1}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    return-void
.end method

.method public onProgress(Ljava/lang/String;JJ)V
    .locals 2

    const-wide/16 v0, 0x0

    cmp-long p1, p4, v0

    if-lez p1, :cond_0

    const-wide/16 v0, 0x64

    mul-long/2addr p2, v0

    .line 2317
    div-long/2addr p2, p4

    const-wide/16 p4, 0x63

    invoke-static {p4, p5, p2, p3}, Ljava/lang/Math;->min(JJ)J

    move-result-wide p1

    long-to-int p1, p1

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    .line 2318
    :goto_0
    iget-object p2, p0, Lru/stalker/anomaly/LauncherActivity$12;->this$0:Lru/stalker/anomaly/LauncherActivity;

    iget-object p3, p0, Lru/stalker/anomaly/LauncherActivity$12;->val$p:Lru/stalker/anomaly/ShopPacks$Pack;

    new-instance p4, Lru/stalker/anomaly/LauncherActivity$12$$ExternalSyntheticLambda0;

    invoke-direct {p4, p0, p3, p1}, Lru/stalker/anomaly/LauncherActivity$12$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/LauncherActivity$12;Lru/stalker/anomaly/ShopPacks$Pack;I)V

    invoke-virtual {p2, p4}, Lru/stalker/anomaly/LauncherActivity;->runOnUiThread(Ljava/lang/Runnable;)V

    return-void
.end method

.method public onStatus(Ljava/lang/String;)V
    .locals 0

    return-void
.end method
