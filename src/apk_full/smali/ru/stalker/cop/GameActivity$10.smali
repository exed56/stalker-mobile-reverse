.class Lru/stalker/cop/GameActivity$10;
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

    .line 1210
    iput-object p1, p0, Lru/stalker/cop/GameActivity$10;->this$0:Lru/stalker/cop/GameActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 8

    .line 1215
    :try_start_0
    invoke-static {}, Lru/stalker/cop/GameActivity;->nativeMenuState()I

    move-result v0

    .line 1216
    invoke-static {}, Lru/stalker/cop/GameActivity;->nativeShopDone()Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 1220
    iget-object v2, p0, Lru/stalker/cop/GameActivity$10;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {v2}, Lru/stalker/cop/GameActivity;->-$$Nest$fgetshopView(Lru/stalker/cop/GameActivity;)Landroid/view/View;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-nez v3, :cond_1

    iget-object v3, p0, Lru/stalker/cop/GameActivity$10;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {v3}, Lru/stalker/cop/GameActivity;->-$$Nest$fgetctrlPanel(Lru/stalker/cop/GameActivity;)Lru/stalker/cop/ControlsPanel;

    move-result-object v3

    if-nez v3, :cond_1

    iget-object v3, p0, Lru/stalker/cop/GameActivity$10;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {v3}, Lru/stalker/cop/GameActivity;->-$$Nest$fgetcontrols(Lru/stalker/cop/GameActivity;)Lru/stalker/cop/TouchControls;

    move-result-object v3

    if-eqz v3, :cond_0

    iget-object v3, p0, Lru/stalker/cop/GameActivity$10;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {v3}, Lru/stalker/cop/GameActivity;->-$$Nest$fgetcontrols(Lru/stalker/cop/GameActivity;)Lru/stalker/cop/TouchControls;

    move-result-object v3

    invoke-virtual {v3}, Lru/stalker/cop/TouchControls;->isEditing()Z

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
    invoke-static {v2, v3}, Lru/stalker/cop/GameActivity;->-$$Nest$msetPill(Lru/stalker/cop/GameActivity;Z)V

    if-eqz v1, :cond_5

    .line 1222
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_5

    .line 1223
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 1224
    const-string v3, "\n"

    invoke-virtual {v1, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v3, v1

    :goto_1
    if-ge v4, v3, :cond_4

    aget-object v6, v1, v4

    .line 1225
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_3

    iget-object v7, p0, Lru/stalker/cop/GameActivity$10;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {v7}, Lru/stalker/cop/GameActivity;->-$$Nest$fgetdelivered(Lru/stalker/cop/GameActivity;)Ljava/util/Set;

    move-result-object v7

    invoke-interface {v7, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_2

    goto :goto_2

    .line 1226
    :cond_2
    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v7, 0xa

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 1227
    iget-object v7, p0, Lru/stalker/cop/GameActivity$10;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {v7}, Lru/stalker/cop/GameActivity;->-$$Nest$fgettoAck(Lru/stalker/cop/GameActivity;)Ljava/util/List;

    move-result-object v7

    invoke-interface {v7, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_3
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 1229
    :cond_4
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_5

    .line 1230
    :try_start_1
    new-instance v1, Ljava/io/FileWriter;

    new-instance v3, Ljava/io/File;

    iget-object v4, p0, Lru/stalker/cop/GameActivity$10;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {v4}, Lru/stalker/cop/GameActivity;->-$$Nest$fgetshopDir(Lru/stalker/cop/GameActivity;)Ljava/io/File;

    move-result-object v4

    const-string v6, "delivered.txt"

    invoke-direct {v3, v4, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v1, v3, v5}, Ljava/io/FileWriter;-><init>(Ljava/io/File;Z)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 1231
    :try_start_2
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/FileWriter;->write(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 1232
    :try_start_3
    invoke-virtual {v1}, Ljava/io/FileWriter;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_4

    :catchall_0
    move-exception v2

    .line 1230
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

    .line 1235
    :catch_0
    :cond_5
    :goto_4
    iget-object v1, p0, Lru/stalker/cop/GameActivity$10;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {v1}, Lru/stalker/cop/GameActivity;->-$$Nest$fgettoAck(Lru/stalker/cop/GameActivity;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_6

    iget-object v1, p0, Lru/stalker/cop/GameActivity$10;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {v1}, Lru/stalker/cop/GameActivity;->-$$Nest$fgetacking(Lru/stalker/cop/GameActivity;)Z

    move-result v1

    if-nez v1, :cond_6

    iget-object v1, p0, Lru/stalker/cop/GameActivity$10;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {v1}, Lru/stalker/cop/GameActivity;->-$$Nest$mack(Lru/stalker/cop/GameActivity;)V

    :cond_6
    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_7

    .line 1236
    iget-object v0, p0, Lru/stalker/cop/GameActivity$10;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {v0}, Lru/stalker/cop/GameActivity;->-$$Nest$fgetfetching(Lru/stalker/cop/GameActivity;)Z

    move-result v0

    if-nez v0, :cond_7

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lru/stalker/cop/GameActivity$10;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {v2}, Lru/stalker/cop/GameActivity;->-$$Nest$fgetlastFetch(Lru/stalker/cop/GameActivity;)J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x4e20

    cmp-long v0, v0, v2

    if-lez v0, :cond_7

    iget-object v0, p0, Lru/stalker/cop/GameActivity$10;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {v0}, Lru/stalker/cop/GameActivity;->-$$Nest$mfetchOrders(Lru/stalker/cop/GameActivity;)V

    .line 1237
    :cond_7
    iget-object v0, p0, Lru/stalker/cop/GameActivity$10;->this$0:Lru/stalker/cop/GameActivity;

    invoke-static {v0}, Lru/stalker/cop/GameActivity;->-$$Nest$fgetshopTick(Lru/stalker/cop/GameActivity;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x2bc

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :catchall_2
    return-void
.end method
