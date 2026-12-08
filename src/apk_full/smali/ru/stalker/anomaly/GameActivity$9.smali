.class Lru/stalker/anomaly/GameActivity$9;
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

    .line 932
    iput-object p1, p0, Lru/stalker/anomaly/GameActivity$9;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 9

    .line 937
    :try_start_0
    invoke-static {}, Lru/stalker/anomaly/GameActivity;->nativeMenuState()I

    move-result v0

    .line 938
    invoke-static {}, Lru/stalker/anomaly/GameActivity;->nativeShopDone()Ljava/lang/String;

    move-result-object v1
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_2

    .line 942
    iget-object v2, p0, Lru/stalker/anomaly/GameActivity$9;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-static {v2}, Lru/stalker/anomaly/GameActivity;->-$$Nest$fgetshopView(Lru/stalker/anomaly/GameActivity;)Landroid/view/View;

    move-result-object v3

    const/4 v4, 0x0

    const/4 v5, 0x1

    if-nez v3, :cond_1

    iget-object v3, p0, Lru/stalker/anomaly/GameActivity$9;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-static {v3}, Lru/stalker/anomaly/GameActivity;->-$$Nest$fgetctrlPanel(Lru/stalker/anomaly/GameActivity;)Lru/stalker/anomaly/ControlsPanel;

    move-result-object v3

    if-nez v3, :cond_1

    iget-object v3, p0, Lru/stalker/anomaly/GameActivity$9;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-static {v3}, Lru/stalker/anomaly/GameActivity;->-$$Nest$fgetcontrols(Lru/stalker/anomaly/GameActivity;)Lru/stalker/anomaly/TouchControls;

    move-result-object v3

    if-eqz v3, :cond_0

    iget-object v3, p0, Lru/stalker/anomaly/GameActivity$9;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-static {v3}, Lru/stalker/anomaly/GameActivity;->-$$Nest$fgetcontrols(Lru/stalker/anomaly/GameActivity;)Lru/stalker/anomaly/TouchControls;

    move-result-object v3

    invoke-virtual {v3}, Lru/stalker/anomaly/TouchControls;->isEditing()Z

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
    invoke-static {v2, v3}, Lru/stalker/anomaly/GameActivity;->-$$Nest$msetPill(Lru/stalker/anomaly/GameActivity;Z)V

    if-eqz v1, :cond_7

    .line 944
    invoke-virtual {v1}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_7

    .line 945
    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2}, Ljava/lang/StringBuilder;-><init>()V

    .line 946
    const-string v3, "\n"

    invoke-virtual {v1, v3}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v3, v1

    :goto_1
    if-ge v4, v3, :cond_6

    aget-object v6, v1, v4

    .line 947
    iget-object v7, p0, Lru/stalker/anomaly/GameActivity$9;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-static {v7}, Lru/stalker/anomaly/GameActivity;->-$$Nest$fgetrestartOrder(Lru/stalker/anomaly/GameActivity;)Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_2

    iget-object v6, p0, Lru/stalker/anomaly/GameActivity$9;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-static {v6}, Lru/stalker/anomaly/GameActivity;->-$$Nest$mpackRestartNow(Lru/stalker/anomaly/GameActivity;)V

    goto :goto_2

    .line 948
    :cond_2
    iget-object v7, p0, Lru/stalker/anomaly/GameActivity$9;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-static {v7}, Lru/stalker/anomaly/GameActivity;->-$$Nest$fgetrestartOrder(Lru/stalker/anomaly/GameActivity;)Ljava/lang/String;

    move-result-object v7

    new-instance v8, Ljava/lang/StringBuilder;

    invoke-direct {v8}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v7, ":nosave"

    invoke-virtual {v8, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v8}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7

    invoke-virtual {v6, v7}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v7

    if-eqz v7, :cond_3

    .line 949
    iget-object v6, p0, Lru/stalker/anomaly/GameActivity$9;->this$0:Lru/stalker/anomaly/GameActivity;

    const/4 v7, 0x0

    invoke-static {v6, v7}, Lru/stalker/anomaly/GameActivity;->-$$Nest$fputrestartOrder(Lru/stalker/anomaly/GameActivity;Ljava/lang/String;)V

    .line 950
    iget-object v6, p0, Lru/stalker/anomaly/GameActivity$9;->this$0:Lru/stalker/anomaly/GameActivity;

    const-string v7, "\u0421\u0435\u0439\u0447\u0430\u0441 \u0438\u0433\u0440\u0430 \u043d\u0435 \u043c\u043e\u0436\u0435\u0442 \u0441\u043e\u0445\u0440\u0430\u043d\u0438\u0442\u044c\u0441\u044f \u2014 \u043f\u043e\u043a\u0443\u043f\u043a\u0430 \u043f\u0440\u0438\u0434\u0451\u0442 \u0432 \u0440\u044e\u043a\u0437\u0430\u043a \u043f\u043e\u0441\u043b\u0435 \u043f\u0435\u0440\u0435\u0437\u0430\u043f\u0443\u0441\u043a\u0430 \u0438\u0433\u0440\u044b"

    invoke-static {v6, v7, v5}, Landroid/widget/Toast;->makeText(Landroid/content/Context;Ljava/lang/CharSequence;I)Landroid/widget/Toast;

    move-result-object v6

    .line 951
    invoke-virtual {v6}, Landroid/widget/Toast;->show()V

    goto :goto_2

    .line 954
    :cond_3
    invoke-virtual {v6}, Ljava/lang/String;->isEmpty()Z

    move-result v7

    if-nez v7, :cond_5

    iget-object v7, p0, Lru/stalker/anomaly/GameActivity$9;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-static {v7}, Lru/stalker/anomaly/GameActivity;->-$$Nest$fgetdelivered(Lru/stalker/anomaly/GameActivity;)Ljava/util/Set;

    move-result-object v7

    invoke-interface {v7, v6}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    move-result v7

    if-nez v7, :cond_4

    goto :goto_2

    .line 955
    :cond_4
    invoke-virtual {v2, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const/16 v7, 0xa

    invoke-virtual {v2, v7}, Ljava/lang/StringBuilder;->append(C)Ljava/lang/StringBuilder;

    .line 956
    iget-object v7, p0, Lru/stalker/anomaly/GameActivity$9;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-static {v7}, Lru/stalker/anomaly/GameActivity;->-$$Nest$fgettoAck(Lru/stalker/anomaly/GameActivity;)Ljava/util/List;

    move-result-object v7

    invoke-interface {v7, v6}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :cond_5
    :goto_2
    add-int/lit8 v4, v4, 0x1

    goto :goto_1

    .line 958
    :cond_6
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->length()I

    move-result v1

    if-lez v1, :cond_7

    .line 959
    :try_start_1
    new-instance v1, Ljava/io/FileWriter;

    new-instance v3, Ljava/io/File;

    iget-object v4, p0, Lru/stalker/anomaly/GameActivity$9;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-static {v4}, Lru/stalker/anomaly/GameActivity;->-$$Nest$fgetshopDir(Lru/stalker/anomaly/GameActivity;)Ljava/io/File;

    move-result-object v4

    const-string v6, "delivered.txt"

    invoke-direct {v3, v4, v6}, Ljava/io/File;-><init>(Ljava/io/File;Ljava/lang/String;)V

    invoke-direct {v1, v3, v5}, Ljava/io/FileWriter;-><init>(Ljava/io/File;Z)V
    :try_end_1
    .catch Ljava/lang/Exception; {:try_start_1 .. :try_end_1} :catch_0

    .line 960
    :try_start_2
    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-virtual {v1, v2}, Ljava/io/FileWriter;->write(Ljava/lang/String;)V
    :try_end_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    .line 961
    :try_start_3
    invoke-virtual {v1}, Ljava/io/FileWriter;->close()V
    :try_end_3
    .catch Ljava/lang/Exception; {:try_start_3 .. :try_end_3} :catch_0

    goto :goto_4

    :catchall_0
    move-exception v2

    .line 959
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

    .line 965
    :catch_0
    :cond_7
    :goto_4
    iget-object v1, p0, Lru/stalker/anomaly/GameActivity$9;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-static {v1}, Lru/stalker/anomaly/GameActivity;->-$$Nest$fgetrestartOrder(Lru/stalker/anomaly/GameActivity;)Ljava/lang/String;

    move-result-object v1

    if-eqz v1, :cond_8

    and-int/lit8 v1, v0, 0x1

    if-eqz v1, :cond_8

    and-int/lit8 v1, v0, 0x2

    if-eqz v1, :cond_8

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v1

    iget-object v3, p0, Lru/stalker/anomaly/GameActivity$9;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-static {v3}, Lru/stalker/anomaly/GameActivity;->-$$Nest$fgetrestartEscAt(Lru/stalker/anomaly/GameActivity;)J

    move-result-wide v3

    sub-long/2addr v1, v3

    const-wide/16 v3, 0x5dc

    cmp-long v1, v1, v3

    if-lez v1, :cond_8

    .line 966
    iget-object v1, p0, Lru/stalker/anomaly/GameActivity$9;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    invoke-static {v1, v2, v3}, Lru/stalker/anomaly/GameActivity;->-$$Nest$fputrestartEscAt(Lru/stalker/anomaly/GameActivity;J)V

    const/16 v1, 0x6f

    .line 967
    invoke-static {v1}, Lorg/libsdl/app/SDLActivity;->onNativeKeyDown(I)V

    .line 968
    invoke-static {v1}, Lorg/libsdl/app/SDLActivity;->onNativeKeyUp(I)V

    .line 970
    :cond_8
    iget-object v1, p0, Lru/stalker/anomaly/GameActivity$9;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-static {v1}, Lru/stalker/anomaly/GameActivity;->-$$Nest$fgettoAck(Lru/stalker/anomaly/GameActivity;)Ljava/util/List;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/List;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_9

    iget-object v1, p0, Lru/stalker/anomaly/GameActivity$9;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-static {v1}, Lru/stalker/anomaly/GameActivity;->-$$Nest$fgetacking(Lru/stalker/anomaly/GameActivity;)Z

    move-result v1

    if-nez v1, :cond_9

    iget-object v1, p0, Lru/stalker/anomaly/GameActivity$9;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-static {v1}, Lru/stalker/anomaly/GameActivity;->-$$Nest$mack(Lru/stalker/anomaly/GameActivity;)V

    :cond_9
    and-int/lit8 v0, v0, 0x2

    if-eqz v0, :cond_a

    .line 971
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity$9;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-static {v0}, Lru/stalker/anomaly/GameActivity;->-$$Nest$fgetfetching(Lru/stalker/anomaly/GameActivity;)Z

    move-result v0

    if-nez v0, :cond_a

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-object v2, p0, Lru/stalker/anomaly/GameActivity$9;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-static {v2}, Lru/stalker/anomaly/GameActivity;->-$$Nest$fgetlastFetch(Lru/stalker/anomaly/GameActivity;)J

    move-result-wide v2

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x4e20

    cmp-long v0, v0, v2

    if-lez v0, :cond_a

    iget-object v0, p0, Lru/stalker/anomaly/GameActivity$9;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-static {v0}, Lru/stalker/anomaly/GameActivity;->-$$Nest$mfetchOrders(Lru/stalker/anomaly/GameActivity;)V

    .line 972
    :cond_a
    iget-object v0, p0, Lru/stalker/anomaly/GameActivity$9;->this$0:Lru/stalker/anomaly/GameActivity;

    invoke-static {v0}, Lru/stalker/anomaly/GameActivity;->-$$Nest$fgetshopTick(Lru/stalker/anomaly/GameActivity;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x2bc

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :catchall_2
    return-void
.end method
