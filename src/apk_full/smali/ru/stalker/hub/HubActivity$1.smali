.class Lru/stalker/hub/HubActivity$1;
.super Ljava/lang/Object;
.source "HubActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/hub/HubActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/hub/HubActivity;


# direct methods
.method constructor <init>(Lru/stalker/hub/HubActivity;)V
    .locals 0

    .line 131
    iput-object p1, p0, Lru/stalker/hub/HubActivity$1;->this$0:Lru/stalker/hub/HubActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 133
    iget-object v0, p0, Lru/stalker/hub/HubActivity$1;->this$0:Lru/stalker/hub/HubActivity;

    invoke-static {v0}, Lru/stalker/hub/HubActivity;->-$$Nest$fgetpromoTimer(Lru/stalker/hub/HubActivity;)Landroid/widget/TextView;

    move-result-object v0

    if-nez v0, :cond_0

    goto :goto_2

    .line 134
    :cond_0
    iget-object v0, p0, Lru/stalker/hub/HubActivity$1;->this$0:Lru/stalker/hub/HubActivity;

    invoke-static {v0}, Lru/stalker/hub/HubActivity;->-$$Nest$fgetpromoEnds(Lru/stalker/hub/HubActivity;)J

    move-result-wide v0

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    sub-long/2addr v0, v2

    .line 135
    iget-object v2, p0, Lru/stalker/hub/HubActivity$1;->this$0:Lru/stalker/hub/HubActivity;

    invoke-static {v2}, Lru/stalker/hub/HubActivity;->-$$Nest$fgetpromoSoon(Lru/stalker/hub/HubActivity;)Z

    move-result v2

    if-eqz v2, :cond_2

    const-wide/16 v2, 0x0

    cmp-long v2, v0, v2

    if-lez v2, :cond_1

    invoke-static {v0, v1}, Lru/stalker/hub/HubActivity;->timeLeft(J)Ljava/lang/String;

    move-result-object v0

    const/16 v1, 0x9

    invoke-virtual {v0, v1}, Ljava/lang/String;->substring(I)Ljava/lang/String;

    move-result-object v0

    new-instance v1, Ljava/lang/StringBuilder;

    const-string v2, "\u0447\u0435\u0440\u0435\u0437 "

    invoke-direct {v1, v2}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v1, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v1}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    goto :goto_0

    :cond_1
    const-string v0, ""

    goto :goto_0

    :cond_2
    invoke-static {v0, v1}, Lru/stalker/hub/HubActivity;->timeLeft(J)Ljava/lang/String;

    move-result-object v0

    .line 136
    :goto_0
    iget-object v1, p0, Lru/stalker/hub/HubActivity$1;->this$0:Lru/stalker/hub/HubActivity;

    invoke-static {v1}, Lru/stalker/hub/HubActivity;->-$$Nest$fgetpromoTimer(Lru/stalker/hub/HubActivity;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v1, v0}, Landroid/widget/TextView;->setText(Ljava/lang/CharSequence;)V

    .line 137
    iget-object v1, p0, Lru/stalker/hub/HubActivity$1;->this$0:Lru/stalker/hub/HubActivity;

    invoke-static {v1}, Lru/stalker/hub/HubActivity;->-$$Nest$fgetpromoTimer(Lru/stalker/hub/HubActivity;)Landroid/widget/TextView;

    move-result-object v1

    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_3

    const/16 v2, 0x8

    goto :goto_1

    :cond_3
    const/4 v2, 0x0

    :goto_1
    invoke-virtual {v1, v2}, Landroid/widget/TextView;->setVisibility(I)V

    .line 138
    invoke-virtual {v0}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    if-nez v0, :cond_4

    iget-object v0, p0, Lru/stalker/hub/HubActivity$1;->this$0:Lru/stalker/hub/HubActivity;

    invoke-static {v0}, Lru/stalker/hub/HubActivity;->-$$Nest$fgetui(Lru/stalker/hub/HubActivity;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    :cond_4
    :goto_2
    return-void
.end method
