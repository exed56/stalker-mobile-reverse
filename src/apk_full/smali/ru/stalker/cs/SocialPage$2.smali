.class Lru/stalker/cs/SocialPage$2;
.super Ljava/lang/Object;
.source "SocialPage.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/cs/SocialPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/cs/SocialPage;


# direct methods
.method constructor <init>(Lru/stalker/cs/SocialPage;)V
    .locals 0

    .line 293
    iput-object p1, p0, Lru/stalker/cs/SocialPage$2;->this$0:Lru/stalker/cs/SocialPage;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 295
    iget-object v0, p0, Lru/stalker/cs/SocialPage$2;->this$0:Lru/stalker/cs/SocialPage;

    invoke-static {v0}, Lru/stalker/cs/SocialPage;->-$$Nest$fgetvisible(Lru/stalker/cs/SocialPage;)Z

    move-result v0

    if-nez v0, :cond_0

    return-void

    .line 296
    :cond_0
    iget-object v0, p0, Lru/stalker/cs/SocialPage$2;->this$0:Lru/stalker/cs/SocialPage;

    const/4 v1, 0x1

    invoke-static {v0, v1}, Lru/stalker/cs/SocialPage;->-$$Nest$mloadMe(Lru/stalker/cs/SocialPage;Z)V

    .line 297
    iget-object v0, p0, Lru/stalker/cs/SocialPage$2;->this$0:Lru/stalker/cs/SocialPage;

    invoke-static {v0}, Lru/stalker/cs/SocialPage;->-$$Nest$fgetcurrent(Lru/stalker/cs/SocialPage;)Ljava/lang/Runnable;

    move-result-object v0

    iget-object v2, p0, Lru/stalker/cs/SocialPage$2;->this$0:Lru/stalker/cs/SocialPage;

    invoke-static {v2}, Lru/stalker/cs/SocialPage;->-$$Nest$fgetzoneScreen(Lru/stalker/cs/SocialPage;)Ljava/lang/Runnable;

    move-result-object v2

    if-eq v0, v2, :cond_1

    iget-object v0, p0, Lru/stalker/cs/SocialPage$2;->this$0:Lru/stalker/cs/SocialPage;

    invoke-static {v0}, Lru/stalker/cs/SocialPage;->-$$Nest$fgetcurrent(Lru/stalker/cs/SocialPage;)Ljava/lang/Runnable;

    move-result-object v0

    iget-object v2, p0, Lru/stalker/cs/SocialPage$2;->this$0:Lru/stalker/cs/SocialPage;

    invoke-static {v2}, Lru/stalker/cs/SocialPage;->-$$Nest$fgethubScreen(Lru/stalker/cs/SocialPage;)Ljava/lang/Runnable;

    move-result-object v2

    if-ne v0, v2, :cond_2

    :cond_1
    iget-object v0, p0, Lru/stalker/cs/SocialPage$2;->this$0:Lru/stalker/cs/SocialPage;

    invoke-static {v0}, Lru/stalker/cs/SocialPage;->-$$Nest$fgetlayer(Lru/stalker/cs/SocialPage;)Landroid/widget/FrameLayout;

    move-result-object v0

    invoke-virtual {v0}, Landroid/widget/FrameLayout;->getVisibility()I

    move-result v0

    if-eqz v0, :cond_2

    .line 298
    iget-object v0, p0, Lru/stalker/cs/SocialPage$2;->this$0:Lru/stalker/cs/SocialPage;

    invoke-static {v0, v1}, Lru/stalker/cs/SocialPage;->-$$Nest$mloadZone(Lru/stalker/cs/SocialPage;Z)V

    .line 299
    iget-object v0, p0, Lru/stalker/cs/SocialPage$2;->this$0:Lru/stalker/cs/SocialPage;

    invoke-static {v0}, Lru/stalker/cs/SocialPage;->-$$Nest$fgetcurrent(Lru/stalker/cs/SocialPage;)Ljava/lang/Runnable;

    move-result-object v0

    iget-object v1, p0, Lru/stalker/cs/SocialPage$2;->this$0:Lru/stalker/cs/SocialPage;

    invoke-static {v1}, Lru/stalker/cs/SocialPage;->-$$Nest$fgethubScreen(Lru/stalker/cs/SocialPage;)Ljava/lang/Runnable;

    move-result-object v1

    if-ne v0, v1, :cond_2

    iget-object v0, p0, Lru/stalker/cs/SocialPage$2;->this$0:Lru/stalker/cs/SocialPage;

    invoke-static {v0}, Lru/stalker/cs/SocialPage;->-$$Nest$mloadAir(Lru/stalker/cs/SocialPage;)V

    .line 301
    :cond_2
    iget-object v0, p0, Lru/stalker/cs/SocialPage$2;->this$0:Lru/stalker/cs/SocialPage;

    invoke-static {v0}, Lru/stalker/cs/SocialPage;->-$$Nest$fgetui(Lru/stalker/cs/SocialPage;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x61a8

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
