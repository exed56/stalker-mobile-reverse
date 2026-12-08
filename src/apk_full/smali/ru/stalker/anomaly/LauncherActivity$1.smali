.class Lru/stalker/anomaly/LauncherActivity$1;
.super Ljava/lang/Object;
.source "LauncherActivity.java"

# interfaces
.implements Ljava/lang/Runnable;


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/LauncherActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/anomaly/LauncherActivity;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/LauncherActivity;)V
    .locals 0

    .line 156
    iput-object p1, p0, Lru/stalker/anomaly/LauncherActivity$1;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 158
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$1;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-static {v0}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$mupdateDownload(Lru/stalker/anomaly/LauncherActivity;)V

    .line 159
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$1;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-static {v0}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$mupdatePda(Lru/stalker/anomaly/LauncherActivity;)V

    .line 160
    iget-object v0, p0, Lru/stalker/anomaly/LauncherActivity$1;->this$0:Lru/stalker/anomaly/LauncherActivity;

    invoke-static {v0}, Lru/stalker/anomaly/LauncherActivity;->-$$Nest$fgetticker(Lru/stalker/anomaly/LauncherActivity;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x1f4

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
