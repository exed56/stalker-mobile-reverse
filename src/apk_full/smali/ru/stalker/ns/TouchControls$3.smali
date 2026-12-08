.class Lru/stalker/ns/TouchControls$3;
.super Ljava/lang/Object;
.source "TouchControls.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/ns/TouchControls;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/ns/TouchControls;


# direct methods
.method constructor <init>(Lru/stalker/ns/TouchControls;)V
    .locals 0

    .line 1273
    iput-object p1, p0, Lru/stalker/ns/TouchControls$3;->this$0:Lru/stalker/ns/TouchControls;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 11

    .line 1275
    iget-object v0, p0, Lru/stalker/ns/TouchControls$3;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v0}, Lru/stalker/ns/TouchControls;->-$$Nest$fgetquickBtn(Lru/stalker/ns/TouchControls;)Lru/stalker/ns/TouchControls$Btn;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 1276
    iget-object v0, p0, Lru/stalker/ns/TouchControls$3;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v0, v1}, Lru/stalker/ns/TouchControls;->-$$Nest$fputquickStage(Lru/stalker/ns/TouchControls;I)V

    return-void

    .line 1277
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 1278
    iget-object v4, p0, Lru/stalker/ns/TouchControls$3;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v4}, Lru/stalker/ns/TouchControls;->-$$Nest$fgetquickStage(Lru/stalker/ns/TouchControls;)I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x2

    const/4 v7, 0x1

    if-eq v4, v7, :cond_a

    const/4 v8, 0x3

    if-eq v4, v6, :cond_8

    if-eq v4, v8, :cond_1

    goto/16 :goto_3

    .line 1298
    :cond_1
    iget-object v4, p0, Lru/stalker/ns/TouchControls$3;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v4}, Lru/stalker/ns/TouchControls;->-$$Nest$fgetquickT(Lru/stalker/ns/TouchControls;)J

    move-result-wide v9

    sub-long/2addr v2, v9

    iget v4, v0, Lru/stalker/ns/TouchControls$Btn;->qslot:I

    const/4 v6, 0x4

    if-ne v4, v6, :cond_2

    const/16 v4, 0x44c

    goto :goto_0

    :cond_2
    iget v4, v0, Lru/stalker/ns/TouchControls$Btn;->qslot:I

    const/4 v6, 0x6

    if-ne v4, v6, :cond_3

    const/16 v4, 0x384

    goto :goto_0

    :cond_3
    const/16 v4, 0x28a

    :goto_0
    int-to-long v9, v4

    cmp-long v2, v2, v9

    if-gez v2, :cond_4

    goto/16 :goto_3

    .line 1299
    :cond_4
    iget-object v2, p0, Lru/stalker/ns/TouchControls$3;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v2}, Lru/stalker/ns/TouchControls;->-$$Nest$fgetfReturn(Lru/stalker/ns/TouchControls;)Z

    move-result v2

    if-eqz v2, :cond_7

    iget-object v2, p0, Lru/stalker/ns/TouchControls$3;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v2}, Lru/stalker/ns/TouchControls;->-$$Nest$fgetquickPrev(Lru/stalker/ns/TouchControls;)I

    move-result v2

    const/4 v3, 0x7

    if-lt v2, v7, :cond_5

    iget-object v2, p0, Lru/stalker/ns/TouchControls$3;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v2}, Lru/stalker/ns/TouchControls;->-$$Nest$fgetquickPrev(Lru/stalker/ns/TouchControls;)I

    move-result v2

    if-le v2, v8, :cond_6

    :cond_5
    iget-object v2, p0, Lru/stalker/ns/TouchControls$3;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v2}, Lru/stalker/ns/TouchControls;->-$$Nest$fgetquickPrev(Lru/stalker/ns/TouchControls;)I

    move-result v2

    if-ne v2, v3, :cond_7

    :cond_6
    iget-object v2, p0, Lru/stalker/ns/TouchControls$3;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v2}, Lru/stalker/ns/TouchControls;->-$$Nest$fgetquickPrev(Lru/stalker/ns/TouchControls;)I

    move-result v2

    iget v0, v0, Lru/stalker/ns/TouchControls$Btn;->qslot:I

    if-eq v2, v0, :cond_7

    iget-object v0, p0, Lru/stalker/ns/TouchControls$3;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v0}, Lru/stalker/ns/TouchControls;->-$$Nest$fgetquickPrev(Lru/stalker/ns/TouchControls;)I

    move-result v2

    add-int/2addr v2, v3

    invoke-static {v0, v2}, Lru/stalker/ns/TouchControls;->-$$Nest$mtapKey(Lru/stalker/ns/TouchControls;I)V

    .line 1300
    :cond_7
    iget-object v0, p0, Lru/stalker/ns/TouchControls$3;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v0, v1}, Lru/stalker/ns/TouchControls;->-$$Nest$fputquickStage(Lru/stalker/ns/TouchControls;I)V

    .line 1301
    iget-object v0, p0, Lru/stalker/ns/TouchControls$3;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v0, v5}, Lru/stalker/ns/TouchControls;->-$$Nest$fputquickBtn(Lru/stalker/ns/TouchControls;Lru/stalker/ns/TouchControls$Btn;)V

    return-void

    .line 1291
    :cond_8
    iget-object v1, p0, Lru/stalker/ns/TouchControls$3;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v1}, Lru/stalker/ns/TouchControls;->-$$Nest$fgetquickHeld(Lru/stalker/ns/TouchControls;)Z

    move-result v1

    if-nez v1, :cond_f

    iget-object v1, p0, Lru/stalker/ns/TouchControls$3;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v1}, Lru/stalker/ns/TouchControls;->-$$Nest$fgetquickT(Lru/stalker/ns/TouchControls;)J

    move-result-wide v4

    sub-long v4, v2, v4

    iget v0, v0, Lru/stalker/ns/TouchControls$Btn;->qslot:I

    if-ne v0, v7, :cond_9

    const/16 v0, 0x5a

    goto :goto_1

    :cond_9
    const/16 v0, 0x8c

    :goto_1
    int-to-long v0, v0

    cmp-long v0, v4, v0

    if-lez v0, :cond_f

    .line 1292
    iget-object v0, p0, Lru/stalker/ns/TouchControls$3;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v0, v7}, Lru/stalker/ns/TouchControls;->-$$Nest$mmouseUp(Lru/stalker/ns/TouchControls;I)V

    .line 1293
    iget-object v0, p0, Lru/stalker/ns/TouchControls$3;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v0, v8}, Lru/stalker/ns/TouchControls;->-$$Nest$fputquickStage(Lru/stalker/ns/TouchControls;I)V

    .line 1294
    iget-object v0, p0, Lru/stalker/ns/TouchControls$3;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v0, v2, v3}, Lru/stalker/ns/TouchControls;->-$$Nest$fputquickT(Lru/stalker/ns/TouchControls;J)V

    goto :goto_3

    .line 1280
    :cond_a
    iget-object v4, p0, Lru/stalker/ns/TouchControls$3;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v4}, Lru/stalker/ns/TouchControls;->-$$Nest$fgethudSlot(Lru/stalker/ns/TouchControls;)I

    move-result v4

    iget v8, v0, Lru/stalker/ns/TouchControls$Btn;->qslot:I

    if-eq v4, v8, :cond_b

    .line 1281
    iget-object v0, p0, Lru/stalker/ns/TouchControls$3;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v0}, Lru/stalker/ns/TouchControls;->-$$Nest$fgetquickT(Lru/stalker/ns/TouchControls;)J

    move-result-wide v6

    sub-long/2addr v2, v6

    const-wide/16 v6, 0x640

    cmp-long v0, v2, v6

    if-lez v0, :cond_f

    iget-object v0, p0, Lru/stalker/ns/TouchControls$3;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v0, v1}, Lru/stalker/ns/TouchControls;->-$$Nest$fputquickStage(Lru/stalker/ns/TouchControls;I)V

    iget-object v0, p0, Lru/stalker/ns/TouchControls$3;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v0, v5}, Lru/stalker/ns/TouchControls;->-$$Nest$fputquickBtn(Lru/stalker/ns/TouchControls;Lru/stalker/ns/TouchControls$Btn;)V

    return-void

    .line 1284
    :cond_b
    iget-object v1, p0, Lru/stalker/ns/TouchControls$3;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v1}, Lru/stalker/ns/TouchControls;->-$$Nest$fgetquickT2(Lru/stalker/ns/TouchControls;)J

    move-result-wide v4

    const-wide/16 v8, 0x0

    cmp-long v1, v4, v8

    if-nez v1, :cond_c

    iget-object v1, p0, Lru/stalker/ns/TouchControls$3;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v1, v2, v3}, Lru/stalker/ns/TouchControls;->-$$Nest$fputquickT2(Lru/stalker/ns/TouchControls;J)V

    .line 1285
    :cond_c
    iget-object v1, p0, Lru/stalker/ns/TouchControls$3;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v1}, Lru/stalker/ns/TouchControls;->-$$Nest$fgetquickT2(Lru/stalker/ns/TouchControls;)J

    move-result-wide v4

    sub-long v4, v2, v4

    iget v0, v0, Lru/stalker/ns/TouchControls$Btn;->qslot:I

    if-ne v0, v7, :cond_d

    const/16 v0, 0x104

    goto :goto_2

    :cond_d
    const/16 v0, 0x17c

    :goto_2
    int-to-long v0, v0

    cmp-long v0, v4, v0

    if-gez v0, :cond_e

    goto :goto_3

    .line 1286
    :cond_e
    iget-object v0, p0, Lru/stalker/ns/TouchControls$3;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v0, v7}, Lru/stalker/ns/TouchControls;->-$$Nest$mmouseDown(Lru/stalker/ns/TouchControls;I)V

    .line 1287
    iget-object v0, p0, Lru/stalker/ns/TouchControls$3;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v0, v6}, Lru/stalker/ns/TouchControls;->-$$Nest$fputquickStage(Lru/stalker/ns/TouchControls;I)V

    .line 1288
    iget-object v0, p0, Lru/stalker/ns/TouchControls$3;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v0, v2, v3}, Lru/stalker/ns/TouchControls;->-$$Nest$fputquickT(Lru/stalker/ns/TouchControls;J)V

    .line 1304
    :cond_f
    :goto_3
    iget-object v0, p0, Lru/stalker/ns/TouchControls$3;->this$0:Lru/stalker/ns/TouchControls;

    invoke-static {v0}, Lru/stalker/ns/TouchControls;->-$$Nest$fgeth(Lru/stalker/ns/TouchControls;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x28

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
