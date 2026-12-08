.class Lru/stalker/cop/MercPanel$1;
.super Ljava/lang/Object;
.source "MercPanel.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/cop/MercPanel;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/cop/MercPanel;


# direct methods
.method constructor <init>(Lru/stalker/cop/MercPanel;)V
    .locals 0

    .line 111
    iput-object p1, p0, Lru/stalker/cop/MercPanel$1;->this$0:Lru/stalker/cop/MercPanel;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 4

    .line 113
    iget-object v0, p0, Lru/stalker/cop/MercPanel$1;->this$0:Lru/stalker/cop/MercPanel;

    invoke-virtual {v0}, Lru/stalker/cop/MercPanel;->isShown()Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 114
    :cond_0
    iget-object v0, p0, Lru/stalker/cop/MercPanel$1;->this$0:Lru/stalker/cop/MercPanel;

    invoke-static {v0}, Lru/stalker/cop/MercPanel;->-$$Nest$fgethost(Lru/stalker/cop/MercPanel;)Lru/stalker/cop/MercPanel$Host;

    move-result-object v0

    invoke-interface {v0}, Lru/stalker/cop/MercPanel$Host;->inGame()Z

    move-result v0

    const/4 v1, -0x1

    if-eqz v0, :cond_1

    invoke-static {}, Lru/stalker/cop/GameActivity;->mercSquad()I

    move-result v0

    goto :goto_0

    :cond_1
    move v0, v1

    :goto_0
    if-gez v0, :cond_2

    goto :goto_1

    :cond_2
    and-int/lit16 v1, v0, 0xff

    :goto_1
    if-ltz v0, :cond_3

    .line 116
    iget-object v2, p0, Lru/stalker/cop/MercPanel$1;->this$0:Lru/stalker/cop/MercPanel;

    shr-int/lit8 v0, v0, 0x8

    and-int/lit16 v0, v0, 0xff

    const/4 v3, 0x1

    invoke-static {v3, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    invoke-static {v2, v0}, Lru/stalker/cop/MercPanel;->-$$Nest$fputmaxAlive(Lru/stalker/cop/MercPanel;I)V

    .line 117
    :cond_3
    iget-object v0, p0, Lru/stalker/cop/MercPanel$1;->this$0:Lru/stalker/cop/MercPanel;

    invoke-static {v0}, Lru/stalker/cop/MercPanel;->-$$Nest$fgetsquad(Lru/stalker/cop/MercPanel;)I

    move-result v0

    if-eq v1, v0, :cond_4

    .line 118
    iget-object v0, p0, Lru/stalker/cop/MercPanel$1;->this$0:Lru/stalker/cop/MercPanel;

    invoke-static {v0, v1}, Lru/stalker/cop/MercPanel;->-$$Nest$fputsquad(Lru/stalker/cop/MercPanel;I)V

    .line 119
    iget-object v0, p0, Lru/stalker/cop/MercPanel$1;->this$0:Lru/stalker/cop/MercPanel;

    invoke-static {v0}, Lru/stalker/cop/MercPanel;->-$$Nest$mupdateSummary(Lru/stalker/cop/MercPanel;)V

    .line 120
    iget-object v0, p0, Lru/stalker/cop/MercPanel$1;->this$0:Lru/stalker/cop/MercPanel;

    invoke-static {v0}, Lru/stalker/cop/MercPanel;->-$$Nest$fgetbanner(Lru/stalker/cop/MercPanel;)Lru/stalker/cop/MercPanel$Banner;

    move-result-object v0

    invoke-virtual {v0}, Lru/stalker/cop/MercPanel$Banner;->invalidate()V

    .line 122
    :cond_4
    iget-object v0, p0, Lru/stalker/cop/MercPanel$1;->this$0:Lru/stalker/cop/MercPanel;

    invoke-static {v0}, Lru/stalker/cop/MercPanel;->-$$Nest$fgetui(Lru/stalker/cop/MercPanel;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x3e8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
