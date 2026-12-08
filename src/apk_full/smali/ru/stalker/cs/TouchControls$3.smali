.class Lru/stalker/cs/TouchControls$3;
.super Ljava/lang/Object;
.source "TouchControls.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/cs/TouchControls;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/cs/TouchControls;


# direct methods
.method constructor <init>(Lru/stalker/cs/TouchControls;)V
    .locals 0

    .line 1112
    iput-object p1, p0, Lru/stalker/cs/TouchControls$3;->this$0:Lru/stalker/cs/TouchControls;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 11

    .line 1114
    iget-object v0, p0, Lru/stalker/cs/TouchControls$3;->this$0:Lru/stalker/cs/TouchControls;

    invoke-static {v0}, Lru/stalker/cs/TouchControls;->-$$Nest$fgetquickBtn(Lru/stalker/cs/TouchControls;)Lru/stalker/cs/TouchControls$Btn;

    move-result-object v0

    const/4 v1, 0x0

    if-nez v0, :cond_0

    .line 1115
    iget-object v0, p0, Lru/stalker/cs/TouchControls$3;->this$0:Lru/stalker/cs/TouchControls;

    invoke-static {v0, v1}, Lru/stalker/cs/TouchControls;->-$$Nest$fputquickStage(Lru/stalker/cs/TouchControls;I)V

    return-void

    .line 1116
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v2

    .line 1117
    iget-object v4, p0, Lru/stalker/cs/TouchControls$3;->this$0:Lru/stalker/cs/TouchControls;

    invoke-static {v4}, Lru/stalker/cs/TouchControls;->-$$Nest$fgetquickStage(Lru/stalker/cs/TouchControls;)I

    move-result v4

    const/4 v5, 0x0

    const/4 v6, 0x2

    const/4 v7, 0x1

    if-eq v4, v7, :cond_8

    const/4 v8, 0x3

    if-eq v4, v6, :cond_6

    if-eq v4, v8, :cond_1

    goto/16 :goto_3

    .line 1137
    :cond_1
    iget-object v4, p0, Lru/stalker/cs/TouchControls$3;->this$0:Lru/stalker/cs/TouchControls;

    invoke-static {v4}, Lru/stalker/cs/TouchControls;->-$$Nest$fgetquickT(Lru/stalker/cs/TouchControls;)J

    move-result-wide v9

    sub-long/2addr v2, v9

    iget v4, v0, Lru/stalker/cs/TouchControls$Btn;->qslot:I

    const/4 v6, 0x4

    if-ne v4, v6, :cond_2

    const/16 v4, 0x44c

    goto :goto_0

    :cond_2
    iget v4, v0, Lru/stalker/cs/TouchControls$Btn;->qslot:I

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

    .line 1138
    :cond_4
    iget-object v2, p0, Lru/stalker/cs/TouchControls$3;->this$0:Lru/stalker/cs/TouchControls;

    invoke-static {v2}, Lru/stalker/cs/TouchControls;->-$$Nest$fgetfReturn(Lru/stalker/cs/TouchControls;)Z

    move-result v2

    if-eqz v2, :cond_5

    iget-object v2, p0, Lru/stalker/cs/TouchControls$3;->this$0:Lru/stalker/cs/TouchControls;

    invoke-static {v2}, Lru/stalker/cs/TouchControls;->-$$Nest$fgetquickPrev(Lru/stalker/cs/TouchControls;)I

    move-result v2

    if-lt v2, v7, :cond_5

    iget-object v2, p0, Lru/stalker/cs/TouchControls$3;->this$0:Lru/stalker/cs/TouchControls;

    invoke-static {v2}, Lru/stalker/cs/TouchControls;->-$$Nest$fgetquickPrev(Lru/stalker/cs/TouchControls;)I

    move-result v2

    if-gt v2, v8, :cond_5

    iget-object v2, p0, Lru/stalker/cs/TouchControls$3;->this$0:Lru/stalker/cs/TouchControls;

    invoke-static {v2}, Lru/stalker/cs/TouchControls;->-$$Nest$fgetquickPrev(Lru/stalker/cs/TouchControls;)I

    move-result v2

    iget v0, v0, Lru/stalker/cs/TouchControls$Btn;->qslot:I

    if-eq v2, v0, :cond_5

    iget-object v0, p0, Lru/stalker/cs/TouchControls$3;->this$0:Lru/stalker/cs/TouchControls;

    invoke-static {v0}, Lru/stalker/cs/TouchControls;->-$$Nest$fgetquickPrev(Lru/stalker/cs/TouchControls;)I

    move-result v2

    add-int/lit8 v2, v2, 0x7

    invoke-static {v0, v2}, Lru/stalker/cs/TouchControls;->-$$Nest$mtapKey(Lru/stalker/cs/TouchControls;I)V

    .line 1139
    :cond_5
    iget-object v0, p0, Lru/stalker/cs/TouchControls$3;->this$0:Lru/stalker/cs/TouchControls;

    invoke-static {v0, v1}, Lru/stalker/cs/TouchControls;->-$$Nest$fputquickStage(Lru/stalker/cs/TouchControls;I)V

    .line 1140
    iget-object v0, p0, Lru/stalker/cs/TouchControls$3;->this$0:Lru/stalker/cs/TouchControls;

    invoke-static {v0, v5}, Lru/stalker/cs/TouchControls;->-$$Nest$fputquickBtn(Lru/stalker/cs/TouchControls;Lru/stalker/cs/TouchControls$Btn;)V

    return-void

    .line 1130
    :cond_6
    iget-object v1, p0, Lru/stalker/cs/TouchControls$3;->this$0:Lru/stalker/cs/TouchControls;

    invoke-static {v1}, Lru/stalker/cs/TouchControls;->-$$Nest$fgetquickHeld(Lru/stalker/cs/TouchControls;)Z

    move-result v1

    if-nez v1, :cond_d

    iget-object v1, p0, Lru/stalker/cs/TouchControls$3;->this$0:Lru/stalker/cs/TouchControls;

    invoke-static {v1}, Lru/stalker/cs/TouchControls;->-$$Nest$fgetquickT(Lru/stalker/cs/TouchControls;)J

    move-result-wide v4

    sub-long v4, v2, v4

    iget v0, v0, Lru/stalker/cs/TouchControls$Btn;->qslot:I

    if-ne v0, v7, :cond_7

    const/16 v0, 0x5a

    goto :goto_1

    :cond_7
    const/16 v0, 0x8c

    :goto_1
    int-to-long v0, v0

    cmp-long v0, v4, v0

    if-lez v0, :cond_d

    .line 1131
    iget-object v0, p0, Lru/stalker/cs/TouchControls$3;->this$0:Lru/stalker/cs/TouchControls;

    invoke-static {v0, v7}, Lru/stalker/cs/TouchControls;->-$$Nest$mmouseUp(Lru/stalker/cs/TouchControls;I)V

    .line 1132
    iget-object v0, p0, Lru/stalker/cs/TouchControls$3;->this$0:Lru/stalker/cs/TouchControls;

    invoke-static {v0, v8}, Lru/stalker/cs/TouchControls;->-$$Nest$fputquickStage(Lru/stalker/cs/TouchControls;I)V

    .line 1133
    iget-object v0, p0, Lru/stalker/cs/TouchControls$3;->this$0:Lru/stalker/cs/TouchControls;

    invoke-static {v0, v2, v3}, Lru/stalker/cs/TouchControls;->-$$Nest$fputquickT(Lru/stalker/cs/TouchControls;J)V

    goto :goto_3

    .line 1119
    :cond_8
    iget-object v4, p0, Lru/stalker/cs/TouchControls$3;->this$0:Lru/stalker/cs/TouchControls;

    invoke-static {v4}, Lru/stalker/cs/TouchControls;->-$$Nest$fgethudSlot(Lru/stalker/cs/TouchControls;)I

    move-result v4

    iget v8, v0, Lru/stalker/cs/TouchControls$Btn;->qslot:I

    if-eq v4, v8, :cond_9

    .line 1120
    iget-object v0, p0, Lru/stalker/cs/TouchControls$3;->this$0:Lru/stalker/cs/TouchControls;

    invoke-static {v0}, Lru/stalker/cs/TouchControls;->-$$Nest$fgetquickT(Lru/stalker/cs/TouchControls;)J

    move-result-wide v6

    sub-long/2addr v2, v6

    const-wide/16 v6, 0x640

    cmp-long v0, v2, v6

    if-lez v0, :cond_d

    iget-object v0, p0, Lru/stalker/cs/TouchControls$3;->this$0:Lru/stalker/cs/TouchControls;

    invoke-static {v0, v1}, Lru/stalker/cs/TouchControls;->-$$Nest$fputquickStage(Lru/stalker/cs/TouchControls;I)V

    iget-object v0, p0, Lru/stalker/cs/TouchControls$3;->this$0:Lru/stalker/cs/TouchControls;

    invoke-static {v0, v5}, Lru/stalker/cs/TouchControls;->-$$Nest$fputquickBtn(Lru/stalker/cs/TouchControls;Lru/stalker/cs/TouchControls$Btn;)V

    return-void

    .line 1123
    :cond_9
    iget-object v1, p0, Lru/stalker/cs/TouchControls$3;->this$0:Lru/stalker/cs/TouchControls;

    invoke-static {v1}, Lru/stalker/cs/TouchControls;->-$$Nest$fgetquickT2(Lru/stalker/cs/TouchControls;)J

    move-result-wide v4

    const-wide/16 v8, 0x0

    cmp-long v1, v4, v8

    if-nez v1, :cond_a

    iget-object v1, p0, Lru/stalker/cs/TouchControls$3;->this$0:Lru/stalker/cs/TouchControls;

    invoke-static {v1, v2, v3}, Lru/stalker/cs/TouchControls;->-$$Nest$fputquickT2(Lru/stalker/cs/TouchControls;J)V

    .line 1124
    :cond_a
    iget-object v1, p0, Lru/stalker/cs/TouchControls$3;->this$0:Lru/stalker/cs/TouchControls;

    invoke-static {v1}, Lru/stalker/cs/TouchControls;->-$$Nest$fgetquickT2(Lru/stalker/cs/TouchControls;)J

    move-result-wide v4

    sub-long v4, v2, v4

    iget v0, v0, Lru/stalker/cs/TouchControls$Btn;->qslot:I

    if-ne v0, v7, :cond_b

    const/16 v0, 0x104

    goto :goto_2

    :cond_b
    const/16 v0, 0x17c

    :goto_2
    int-to-long v0, v0

    cmp-long v0, v4, v0

    if-gez v0, :cond_c

    goto :goto_3

    .line 1125
    :cond_c
    iget-object v0, p0, Lru/stalker/cs/TouchControls$3;->this$0:Lru/stalker/cs/TouchControls;

    invoke-static {v0, v7}, Lru/stalker/cs/TouchControls;->-$$Nest$mmouseDown(Lru/stalker/cs/TouchControls;I)V

    .line 1126
    iget-object v0, p0, Lru/stalker/cs/TouchControls$3;->this$0:Lru/stalker/cs/TouchControls;

    invoke-static {v0, v6}, Lru/stalker/cs/TouchControls;->-$$Nest$fputquickStage(Lru/stalker/cs/TouchControls;I)V

    .line 1127
    iget-object v0, p0, Lru/stalker/cs/TouchControls$3;->this$0:Lru/stalker/cs/TouchControls;

    invoke-static {v0, v2, v3}, Lru/stalker/cs/TouchControls;->-$$Nest$fputquickT(Lru/stalker/cs/TouchControls;J)V

    .line 1143
    :cond_d
    :goto_3
    iget-object v0, p0, Lru/stalker/cs/TouchControls$3;->this$0:Lru/stalker/cs/TouchControls;

    invoke-static {v0}, Lru/stalker/cs/TouchControls;->-$$Nest$fgeth(Lru/stalker/cs/TouchControls;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x28

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
