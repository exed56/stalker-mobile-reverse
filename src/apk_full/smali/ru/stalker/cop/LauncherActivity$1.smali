.class Lru/stalker/cop/LauncherActivity$1;
.super Ljava/lang/Object;
.source "LauncherActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/cop/LauncherActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/cop/LauncherActivity;


# direct methods
.method constructor <init>(Lru/stalker/cop/LauncherActivity;)V
    .locals 0

    .line 157
    iput-object p1, p0, Lru/stalker/cop/LauncherActivity$1;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 159
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$1;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cop/LauncherActivity;->-$$Nest$mupdateDownload(Lru/stalker/cop/LauncherActivity;)V

    .line 160
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$1;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cop/LauncherActivity;->-$$Nest$mupdatePda(Lru/stalker/cop/LauncherActivity;)V

    .line 161
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$1;->this$0:Lru/stalker/cop/LauncherActivity;

    invoke-static {v0}, Lru/stalker/cop/LauncherActivity;->-$$Nest$fgetticker(Lru/stalker/cop/LauncherActivity;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x1f4

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
