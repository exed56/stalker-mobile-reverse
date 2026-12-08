.class Lru/stalker/soc/LauncherActivity$4;
.super Ljava/lang/Object;
.source "LauncherActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/soc/LauncherActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/soc/LauncherActivity;


# direct methods
.method constructor <init>(Lru/stalker/soc/LauncherActivity;)V
    .locals 0

    .line 1497
    iput-object p1, p0, Lru/stalker/soc/LauncherActivity$4;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$run$0$ru-stalker-soc-LauncherActivity$4(II)V
    .locals 1

    .line 1500
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$4;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-static {v0}, Lru/stalker/soc/LauncherActivity;->-$$Nest$fgetonlineBadge(Lru/stalker/soc/LauncherActivity;)Lru/stalker/soc/OnlineBadge;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$4;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-virtual {v0}, Lru/stalker/soc/LauncherActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$4;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-virtual {v0}, Lru/stalker/soc/LauncherActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1501
    :cond_0
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$4;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-static {v0}, Lru/stalker/soc/LauncherActivity;->-$$Nest$fgetonlineBadge(Lru/stalker/soc/LauncherActivity;)Lru/stalker/soc/OnlineBadge;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lru/stalker/soc/OnlineBadge;->set(II)V

    .line 1502
    iget-object p1, p0, Lru/stalker/soc/LauncherActivity$4;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-static {p1}, Lru/stalker/soc/LauncherActivity;->-$$Nest$fgetmainPage(Lru/stalker/soc/LauncherActivity;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lru/stalker/soc/LauncherActivity$4;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-static {p1}, Lru/stalker/soc/LauncherActivity;->-$$Nest$fgetonlineBadge(Lru/stalker/soc/LauncherActivity;)Lru/stalker/soc/OnlineBadge;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lru/stalker/soc/OnlineBadge;->setAlpha(F)V

    :cond_1
    :goto_0
    return-void
.end method

.method public run()V
    .locals 3

    .line 1499
    new-instance v0, Lru/stalker/soc/LauncherActivity$4$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lru/stalker/soc/LauncherActivity$4$$ExternalSyntheticLambda0;-><init>(Lru/stalker/soc/LauncherActivity$4;)V

    invoke-static {v0}, Lru/stalker/soc/Presence;->fetch(Lru/stalker/soc/Presence$Result;)V

    .line 1504
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$4;->this$0:Lru/stalker/soc/LauncherActivity;

    invoke-static {v0}, Lru/stalker/soc/LauncherActivity;->-$$Nest$fgetticker(Lru/stalker/soc/LauncherActivity;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x7530

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
