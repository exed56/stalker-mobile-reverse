.class Lru/stalker/cop/GameActivity$13;
.super Ljava/lang/Object;
.source "GameActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/cop/GameActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/cop/GameActivity;


# direct methods
.method constructor <init>(Lru/stalker/cop/GameActivity;)V
    .locals 0

    .line 1598
    iput-object p1, p0, Lru/stalker/cop/GameActivity$13;->this$0:Lru/stalker/cop/GameActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 1601
    :try_start_0
    invoke-static {}, Lru/stalker/cop/GameActivity;->nativeWantRefresh()I

    move-result v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/16 v1, 0x3c

    if-le v0, v1, :cond_0

    .line 1604
    iget-object v2, p0, Lru/stalker/cop/GameActivity$13;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {v2}, Lru/stalker/cop/GameActivity;->-$$Nest$mthermalHot(Lru/stalker/cop/GameActivity;)Z

    move-result v2

    if-eqz v2, :cond_0

    move v0, v1

    :cond_0
    if-lez v0, :cond_2

    .line 1605
    iget-object v1, p0, Lru/stalker/cop/GameActivity$13;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {v1}, Lru/stalker/cop/GameActivity;->-$$Nest$fgetpaceHz(Lru/stalker/cop/GameActivity;)I

    move-result v1

    if-eq v0, v1, :cond_2

    .line 1606
    iget-object v1, p0, Lru/stalker/cop/GameActivity$13;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {v1, v0}, Lru/stalker/cop/GameActivity;->-$$Nest$mmodeFor(Lru/stalker/cop/GameActivity;I)Landroid/view/Display$Mode;

    move-result-object v1

    if-eqz v1, :cond_1

    .line 1608
    iget-object v2, p0, Lru/stalker/cop/GameActivity$13;->this$0:Lru/stalker/cop/GameActivity;

    invoke-virtual {v2}, Lru/stalker/cop/GameActivity;->getWindow()Landroid/view/Window;

    move-result-object v2

    invoke-virtual {v2}, Landroid/view/Window;->getAttributes()Landroid/view/WindowManager$LayoutParams;

    move-result-object v2

    .line 1609
    invoke-virtual {v1}, Landroid/view/Display$Mode;->getModeId()I

    move-result v1

    iput v1, v2, Landroid/view/WindowManager$LayoutParams;->preferredDisplayModeId:I

    .line 1610
    iget-object v1, p0, Lru/stalker/cop/GameActivity$13;->this$0:Lru/stalker/cop/GameActivity;

    invoke-virtual {v1}, Lru/stalker/cop/GameActivity;->getWindow()Landroid/view/Window;

    move-result-object v1

    invoke-virtual {v1, v2}, Landroid/view/Window;->setAttributes(Landroid/view/WindowManager$LayoutParams;)V

    .line 1611
    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "display pace "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " Hz"

    invoke-virtual {v1, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v1

    invoke-static {v1}, Lru/stalker/cop/GameActivity;->note(Ljava/lang/String;)V

    .line 1613
    :cond_1
    iget-object v1, p0, Lru/stalker/cop/GameActivity$13;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {v1, v0}, Lru/stalker/cop/GameActivity;->-$$Nest$fputpaceHz(Lru/stalker/cop/GameActivity;I)V

    .line 1615
    :cond_2
    iget-object v0, p0, Lru/stalker/cop/GameActivity$13;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {v0}, Lru/stalker/cop/GameActivity;->-$$Nest$fgetpaceTick(Lru/stalker/cop/GameActivity;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x1f4

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :catchall_0
    return-void
.end method
