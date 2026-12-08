.class Lru/stalker/anomaly/GameActivity$18;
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

    .line 1656
    iput-object p1, p0, Lru/stalker/anomaly/GameActivity$18;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$run$0$ru-stalker-anomaly-GameActivity$18(Ljava/io/File;)V
    .locals 1

    .line 1662
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity$18;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-static {v0, p1}, Lru/stalker/anomaly/LiveSync;->fetch(Landroid/content/Context;Ljava/io/File;)V

    return-void
.end method

.method synthetic lambda$run$1$ru-stalker-anomaly-GameActivity$18(Ljava/lang/String;)V
    .locals 1

    .line 1667
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity$18;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-static {v0, p1}, Lru/stalker/anomaly/LiveSync;->snap(Landroid/content/Context;Ljava/lang/String;)V

    return-void
.end method

.method public run()V
    .locals 4

    .line 1658
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity$18;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-static {v0}, Lru/stalker/anomaly/GameActivity;->-$$Nest$fgetliveHud(Lru/stalker/anomaly/GameActivity;)Lru/stalker/anomaly/LiveHud;

    move-result-object v0

    if-nez v0, :cond_0

    return-void

    .line 1659
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity$18;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-virtual {v0}, Lru/stalker/anomaly/GameActivity;->getIntent()Landroid/content/Intent;

    move-result-object v0

    const-string v1, "shop_dir"

    invoke-virtual {v0, v1}, Landroid/content/Intent;->getStringExtra(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    if-nez v0, :cond_1

    const/4 v0, 0x0

    goto :goto_0

    .line 1660
    :cond_1
    new-instance v1, Ljava/io/File;

    invoke-direct {v1, v0}, Ljava/io/File;-><init>(Ljava/lang/String;)V

    move-object v0, v1

    .line 1661
    :goto_0
    iget-object v1, p0, Lru/stalker/anomaly/GameActivity$18;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-static {v1}, Lru/stalker/anomaly/GameActivity;->-$$Nest$fgetliveN(Lru/stalker/anomaly/GameActivity;)I

    move-result v2

    add-int/lit8 v3, v2, 0x1

    invoke-static {v1, v3}, Lru/stalker/anomaly/GameActivity;->-$$Nest$fputliveN(Lru/stalker/anomaly/GameActivity;I)V

    .line 1662
    rem-int/lit8 v1, v2, 0x6

    if-nez v1, :cond_2

    if-eqz v0, :cond_2

    iget-object v1, p0, Lru/stalker/anomaly/GameActivity$18;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-static {v1}, Lru/stalker/anomaly/GameActivity;->-$$Nest$fgetliveIo(Lru/stalker/anomaly/GameActivity;)Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    new-instance v3, Lru/stalker/anomaly/GameActivity$18$$ExternalSyntheticLambda0;

    invoke-direct {v3, p0, v0}, Lru/stalker/anomaly/GameActivity$18$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/GameActivity$18;Ljava/io/File;)V

    invoke-interface {v1, v3}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1663
    :cond_2
    rem-int/lit8 v2, v2, 0x4

    const/4 v0, 0x1

    if-ne v2, v0, :cond_3

    .line 1665
    :try_start_0
    invoke-static {}, Lru/stalker/anomaly/GameActivity;->nativeLiveSnap()Ljava/lang/String;

    move-result-object v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    goto :goto_1

    :catchall_0
    const-string v0, ""

    .line 1667
    :goto_1
    iget-object v1, p0, Lru/stalker/anomaly/GameActivity$18;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-static {v1}, Lru/stalker/anomaly/GameActivity;->-$$Nest$fgetliveIo(Lru/stalker/anomaly/GameActivity;)Ljava/util/concurrent/ExecutorService;

    move-result-object v1

    new-instance v2, Lru/stalker/anomaly/GameActivity$18$$ExternalSyntheticLambda1;

    invoke-direct {v2, p0, v0}, Lru/stalker/anomaly/GameActivity$18$$ExternalSyntheticLambda1;-><init>(Lru/stalker/anomaly/GameActivity$18;Ljava/lang/String;)V

    invoke-interface {v1, v2}, Ljava/util/concurrent/ExecutorService;->execute(Ljava/lang/Runnable;)V

    .line 1669
    :cond_3
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity$18;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-static {v0}, Lru/stalker/anomaly/GameActivity;->-$$Nest$fgetpaceTick(Lru/stalker/anomaly/GameActivity;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x7530

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
