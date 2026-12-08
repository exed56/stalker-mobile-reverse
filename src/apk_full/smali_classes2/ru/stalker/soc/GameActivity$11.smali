.class Lru/stalker/soc/GameActivity$11;
.super Ljava/lang/Object;
.source "GameActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/soc/GameActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/soc/GameActivity;


# direct methods
.method constructor <init>(Lru/stalker/soc/GameActivity;)V
    .locals 0

    .line 1303
    iput-object p1, p0, Lru/stalker/soc/GameActivity$11;->this$0:Lru/stalker/soc/GameActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 1308
    :try_start_0
    invoke-static {}, Lru/stalker/soc/GameActivity;->nativeMenuState()I

    move-result v0

    .line 1309
    invoke-static {}, Lru/stalker/soc/GameActivity;->nativeShopDone()Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 1313
    iget-object v2, p0, Lru/stalker/soc/GameActivity$11;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v2}, Lru/stalker/soc/GameActivity;->-$$Nest$fgetshopView(Lru/stalker/soc/GameActivity;)Landroid/view/View;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-nez v3, :cond_1

    iget-object v3, p0, Lru/stalker/soc/GameActivity$11;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v3}, Lru/stalker/soc/GameActivity;->-$$Nest$fgetctrlPanel(Lru/stalker/soc/GameActivity;)Lru/stalker/soc/ControlsPanel;

    move-result-object v3

    if-nez v3, :cond_1

    iget-object v3, p0, Lru/stalker/soc/GameActivity$11;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v3}, Lru/stalker/soc/GameActivity;->-$$Nest$fgetcontrols(Lru/stalker/soc/GameActivity;)Lru/stalker/soc/TouchControls;

    move-result-object v3

    if-eqz v3, :cond_0

    iget-object v3, p0, Lru/stalker/soc/GameActivity$11;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v3}, Lru/stalker/soc/GameActivity;->-$$Nest$fgetcontrols(Lru/stalker/soc/GameActivity;)Lru/stalker/soc/TouchControls;

    move-result-object v3

    invoke-virtual {v3}, Lru/stalker/soc/TouchControls;->isEditing()Z

    move-result v3

    if-nez v3, :cond_1

    :cond_0
    and-int/lit8 v3, v0, 0x3

    const/4 v6, 0x3

    if-ne v3, v6, :cond_1

    and-int/lit8 v3, v0, 0x10

    if-eqz v3, :cond_1

    move v3, v5

    goto :goto_0

    :cond_1
    move v3, v4

    :goto_0
    invoke-static {v2, v3}, Lru/stalker/soc/GameActivity;->-$$Nest$msetPill(Lru/stalker/soc/GameActivity;Z)V

    if-eqz v1, :cond_5

    .line 1315
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_5

    .line 1316
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 1317
    const-string v3, "\n"

    invoke-virtual {v1, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v3, v1

    :goto_1
    if-ge v4, v3, :cond_4

    aget-object v6, v1, v4

    .line 1318
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_3

    iget-object v7, p0, Lru/stalker/soc/GameActivity$11;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v7}, Lru/stalker/soc/GameActivity;->-$$Nest$fgetdelivered(Lru/stalker/soc/GameActivity;)Ljava/util/Set;

    move-result-object v7

    invoke-interface {v7, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_2

    goto :goto_2

    .line 1319
    :cond_2
    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v7, 0xa

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1320
    iget-object v7, p0, Lru/stalker/soc/GameActivity$11;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v7}, Lru/stalker/soc/GameActivity;->-$$Nest$fgettoAck(Lru/stalker/soc/GameActivity;)Ljava/util/List;

    move-result-object v7

    invoke-interface {v7, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 1322
    :cond_4
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_5

    .line 1323
    :try_start_1
    new-instance v1, Ljava/io/FileWriter;

    new-instance v3, Ljava/io/File;

    iget-object v4, p0, Lru/stalker/soc/GameActivity$11;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v4}, Lru/stalker/soc/GameActivity;->-$$Nest$fgetshopDir(Lru/stalker/soc/GameActivity;)Ljava/io/File;

    move-result-object v4

    const-string v6, "delivered.txt"

    invoke-direct {v3, v4, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v1, v3, v5}, Ljava/io/FileWriter;-><init>(Ljava/io/File;Z)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 1324
    :try_start_2
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/FileWriter;->write(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1325
    :try_start_3
    invoke-virtual {v1}, Ljava/io/FileWriter;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_4

    :catchall_0
    move-exception v2

    .line 1323
    :try_start_4
    invoke-virtual {v1}, Ljava/io/FileWriter;->close()V
    :try_end_4
    .catchall {:try_start_4 .. :try_end_4} :catchall_1

    goto :goto_3

    :catchall_1
    move-exception v1

    :try_start_5
    invoke-virtual {v2, v1}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :goto_3
    throw v2
    :try_end_5
    .catch Ljava/lang/Exception; {:try_start_5 .. :try_end_5} :catch_0

    .line 1328
    :catch_0
    :cond_5
    :goto_4
    iget-object v1, p0, Lru/stalker/soc/GameActivity$11;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v1}, Lru/stalker/soc/GameActivity;->-$$Nest$fgettoAck(Lru/stalker/soc/GameActivity;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_6

    iget-object v1, p0, Lru/stalker/soc/GameActivity$11;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v1}, Lru/stalker/soc/GameActivity;->-$$Nest$fgetacking(Lru/stalker/soc/GameActivity;)Z

    move-result v1

    if-nez v1, :cond_6

    iget-object v1, p0, Lru/stalker/soc/GameActivity$11;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v1}, Lru/stalker/soc/GameActivity;->-$$Nest$mack(Lru/stalker/soc/GameActivity;)V

    :cond_6
    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_7

    .line 1329
    iget-object v0, p0, Lru/stalker/soc/GameActivity$11;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v0}, Lru/stalker/soc/GameActivity;->-$$Nest$fgetfetching(Lru/stalker/soc/GameActivity;)Z

    move-result v0

    if-nez v0, :cond_7

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lru/stalker/soc/GameActivity$11;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v2}, Lru/stalker/soc/GameActivity;->-$$Nest$fgetlastFetch(Lru/stalker/soc/GameActivity;)J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x4e20

    cmp-long v0, v0, v2

    if-lez v0, :cond_7

    iget-object v0, p0, Lru/stalker/soc/GameActivity$11;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v0}, Lru/stalker/soc/GameActivity;->-$$Nest$mfetchOrders(Lru/stalker/soc/GameActivity;)V

    .line 1330
    :cond_7
    iget-object v0, p0, Lru/stalker/soc/GameActivity$11;->this$0:Lru/stalker/soc/GameActivity;

    invoke-static {v0}, Lru/stalker/soc/GameActivity;->-$$Nest$fgetshopTick(Lru/stalker/soc/GameActivity;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x2bc

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :catchall_2
    return-void
.end method
