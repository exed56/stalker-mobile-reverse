.class Lru/stalker/ts/SocialPage$2;
.super Ljava/lang/Object;
.source "SocialPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/ts/SocialPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/ts/SocialPage;


# direct methods
.method constructor <init>(Lru/stalker/ts/SocialPage;)V
    .locals 0

    .line 297
    iput-object p1, p0, Lru/stalker/ts/SocialPage$2;->this$0:Lru/stalker/ts/SocialPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 299
    iget-object v0, p0, Lru/stalker/ts/SocialPage$2;->this$0:Lru/stalker/ts/SocialPage;

    invoke-static {v0}, Lru/stalker/ts/SocialPage;->-$$Nest$fgetvisible(Lru/stalker/ts/SocialPage;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 300
    :cond_0
    iget-object v0, p0, Lru/stalker/ts/SocialPage$2;->this$0:Lru/stalker/ts/SocialPage;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lru/stalker/ts/SocialPage;->-$$Nest$mloadMe(Lru/stalker/ts/SocialPage;Z)V

    .line 301
    iget-object v0, p0, Lru/stalker/ts/SocialPage$2;->this$0:Lru/stalker/ts/SocialPage;

    invoke-static {v0}, Lru/stalker/ts/SocialPage;->-$$Nest$fgetcurrent(Lru/stalker/ts/SocialPage;)Ljava/lang/Runnable;

    move-result-object v0

    iget-object v2, p0, Lru/stalker/ts/SocialPage$2;->this$0:Lru/stalker/ts/SocialPage;

    invoke-static {v2}, Lru/stalker/ts/SocialPage;->-$$Nest$fgetzoneScreen(Lru/stalker/ts/SocialPage;)Ljava/lang/Runnable;

    move-result-object v2

    if-eq v0, v2, :cond_1

    iget-object v0, p0, Lru/stalker/ts/SocialPage$2;->this$0:Lru/stalker/ts/SocialPage;

    invoke-static {v0}, Lru/stalker/ts/SocialPage;->-$$Nest$fgetcurrent(Lru/stalker/ts/SocialPage;)Ljava/lang/Runnable;

    move-result-object v0

    iget-object v2, p0, Lru/stalker/ts/SocialPage$2;->this$0:Lru/stalker/ts/SocialPage;

    invoke-static {v2}, Lru/stalker/ts/SocialPage;->-$$Nest$fgethubScreen(Lru/stalker/ts/SocialPage;)Ljava/lang/Runnable;

    move-result-object v2

    if-ne v0, v2, :cond_2

    :cond_1
    iget-object v0, p0, Lru/stalker/ts/SocialPage$2;->this$0:Lru/stalker/ts/SocialPage;

    invoke-static {v0}, Lru/stalker/ts/SocialPage;->-$$Nest$fgetlayer(Lru/stalker/ts/SocialPage;)Landroid/widget/FrameLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_2

    .line 302
    iget-object v0, p0, Lru/stalker/ts/SocialPage$2;->this$0:Lru/stalker/ts/SocialPage;

    invoke-static {v0, v1}, Lru/stalker/ts/SocialPage;->-$$Nest$mloadZone(Lru/stalker/ts/SocialPage;Z)V

    .line 303
    iget-object v0, p0, Lru/stalker/ts/SocialPage$2;->this$0:Lru/stalker/ts/SocialPage;

    invoke-static {v0}, Lru/stalker/ts/SocialPage;->-$$Nest$fgetcurrent(Lru/stalker/ts/SocialPage;)Ljava/lang/Runnable;

    move-result-object v0

    iget-object v1, p0, Lru/stalker/ts/SocialPage$2;->this$0:Lru/stalker/ts/SocialPage;

    invoke-static {v1}, Lru/stalker/ts/SocialPage;->-$$Nest$fgethubScreen(Lru/stalker/ts/SocialPage;)Ljava/lang/Runnable;

    move-result-object v1

    if-ne v0, v1, :cond_2

    iget-object v0, p0, Lru/stalker/ts/SocialPage$2;->this$0:Lru/stalker/ts/SocialPage;

    invoke-static {v0}, Lru/stalker/ts/SocialPage;->-$$Nest$mloadAir(Lru/stalker/ts/SocialPage;)V

    .line 305
    :cond_2
    iget-object v0, p0, Lru/stalker/ts/SocialPage$2;->this$0:Lru/stalker/ts/SocialPage;

    invoke-static {v0}, Lru/stalker/ts/SocialPage;->-$$Nest$fgetui(Lru/stalker/ts/SocialPage;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x61a8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
