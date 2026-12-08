.class Lru/stalker/ts/LauncherActivity$4;
.super Ljava/lang/Object;
.source "LauncherActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/ts/LauncherActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/ts/LauncherActivity;


# direct methods
.method constructor <init>(Lru/stalker/ts/LauncherActivity;)V
    .locals 0

    .line 1508
    iput-object p1, p0, Lru/stalker/ts/LauncherActivity$4;->this$0:Lru/stalker/ts/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method synthetic lambda$run$0$ru-stalker-ts-LauncherActivity$4(II)V
    .locals 1

    .line 1511
    iget-object v0, p0, Lru/stalker/ts/LauncherActivity$4;->this$0:Lru/stalker/ts/LauncherActivity;

    invoke-static {v0}, Lru/stalker/ts/LauncherActivity;->-$$Nest$fgetonlineBadge(Lru/stalker/ts/LauncherActivity;)Lru/stalker/ts/OnlineBadge;

    move-result-object v0

    if-eqz v0, :cond_1

    iget-object v0, p0, Lru/stalker/ts/LauncherActivity$4;->this$0:Lru/stalker/ts/LauncherActivity;

    invoke-virtual {v0}, Lru/stalker/ts/LauncherActivity;->isFinishing()Z

    move-result v0

    if-nez v0, :cond_1

    iget-object v0, p0, Lru/stalker/ts/LauncherActivity$4;->this$0:Lru/stalker/ts/LauncherActivity;

    invoke-virtual {v0}, Lru/stalker/ts/LauncherActivity;->isDestroyed()Z

    move-result v0

    if-eqz v0, :cond_0

    goto :goto_0

    .line 1512
    :cond_0
    iget-object v0, p0, Lru/stalker/ts/LauncherActivity$4;->this$0:Lru/stalker/ts/LauncherActivity;

    invoke-static {v0}, Lru/stalker/ts/LauncherActivity;->-$$Nest$fgetonlineBadge(Lru/stalker/ts/LauncherActivity;)Lru/stalker/ts/OnlineBadge;

    move-result-object v0

    invoke-virtual {v0, p1, p2}, Lru/stalker/ts/OnlineBadge;->set(II)V

    .line 1513
    iget-object p1, p0, Lru/stalker/ts/LauncherActivity$4;->this$0:Lru/stalker/ts/LauncherActivity;

    invoke-static {p1}, Lru/stalker/ts/LauncherActivity;->-$$Nest$fgetmainPage(Lru/stalker/ts/LauncherActivity;)Landroid/view/View;

    move-result-object p1

    invoke-virtual {p1}, Landroid/view/View;->getVisibility()I

    move-result p1

    if-eqz p1, :cond_1

    iget-object p1, p0, Lru/stalker/ts/LauncherActivity$4;->this$0:Lru/stalker/ts/LauncherActivity;

    invoke-static {p1}, Lru/stalker/ts/LauncherActivity;->-$$Nest$fgetonlineBadge(Lru/stalker/ts/LauncherActivity;)Lru/stalker/ts/OnlineBadge;

    move-result-object p1

    const/4 p2, 0x0

    invoke-virtual {p1, p2}, Lru/stalker/ts/OnlineBadge;->setAlpha(F)V

    :cond_1
    :goto_0
    return-void
.end method

.method public run()V
    .locals 3

    .line 1510
    new-instance v0, Lru/stalker/ts/LauncherActivity$4$$ExternalSyntheticLambda0;

    invoke-direct {v0, p0}, Lru/stalker/ts/LauncherActivity$4$$ExternalSyntheticLambda0;-><init>(Lru/stalker/ts/LauncherActivity$4;)V

    invoke-static {v0}, Lru/stalker/ts/Presence;->fetch(Lru/stalker/ts/Presence$Result;)V

    .line 1515
    iget-object v0, p0, Lru/stalker/ts/LauncherActivity$4;->this$0:Lru/stalker/ts/LauncherActivity;

    invoke-static {v0}, Lru/stalker/ts/LauncherActivity;->-$$Nest$fgetticker(Lru/stalker/ts/LauncherActivity;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x7530

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
