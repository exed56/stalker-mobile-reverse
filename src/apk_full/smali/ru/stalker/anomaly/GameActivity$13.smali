.class Lru/stalker/anomaly/GameActivity$13;
.super Ljava/lang/Object;
.source "GameActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/GameActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/anomaly/GameActivity;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/GameActivity;)V
    .locals 0

    .line 1446
    iput-object p1, p0, Lru/stalker/anomaly/GameActivity$13;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1449
    :try_start_0
    invoke-static {}, Lru/stalker/anomaly/GameActivity;->nativeWantRefresh()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 v1, 0x3c

    if-le v0, v1, :cond_0

    .line 1452
    iget-object v2, p0, Lru/stalker/anomaly/GameActivity$13;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-static {v2}, Lru/stalker/anomaly/GameActivity;->-$$Nest$mthermalHot(Lru/stalker/anomaly/GameActivity;)Z

    move-result v2

    if-eqz v2, :cond_0

    move v0, v1

    .line 1453
    :cond_0
    const-string v1, "ayn"

    sget-object v2, Landroid/os/Build;->MANUFACTURER:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v1

    if-eqz v1, :cond_1

    const/4 v0, 0x0

    :cond_1
    if-lez v0, :cond_3

    .line 1454
    iget-object v1, p0, Lru/stalker/anomaly/GameActivity$13;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-static {v1}, Lru/stalker/anomaly/GameActivity;->-$$Nest$fgetpaceHz(Lru/stalker/anomaly/GameActivity;)I

    move-result v1

    if-eq v0, v1, :cond_3

    .line 1455
    iget-object v1, p0, Lru/stalker/anomaly/GameActivity$13;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-static {v1, v0}, Lru/stalker/anomaly/GameActivity;->-$$Nest$mmodeFor(Lru/stalker/anomaly/GameActivity;I)Landroid/view/Display$Mode;

    move-result-object v1

    if-eqz v1, :cond_2

    .line 1457
    iget-object v2, p0, Lru/stalker/anomaly/GameActivity$13;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-virtual {v2}, Lru/stalker/anomaly/GameActivity;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    .line 1458
    invoke-virtual {v1}, Landroid/view/Display$Mode;->getModeId()I

    move-result v1

    iput v1, v2, Landroid/view/WindowManager$LayoutParams;->preferredDisplayModeId:I

    .line 1459
    iget-object v1, p0, Lru/stalker/anomaly/GameActivity$13;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-virtual {v1}, Lru/stalker/anomaly/GameActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 1460
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "display pace "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " Hz"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/anomaly/GameActivity;->note(Ljava/lang/String;)V

    .line 1462
    :cond_2
    iget-object v1, p0, Lru/stalker/anomaly/GameActivity$13;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-static {v1, v0}, Lru/stalker/anomaly/GameActivity;->-$$Nest$fputpaceHz(Lru/stalker/anomaly/GameActivity;I)V

    .line 1464
    :cond_3
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity$13;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-static {v0}, Lru/stalker/anomaly/GameActivity;->-$$Nest$fgetpaceTick(Lru/stalker/anomaly/GameActivity;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x1f4

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :catchall_0
    return-void
.end method
