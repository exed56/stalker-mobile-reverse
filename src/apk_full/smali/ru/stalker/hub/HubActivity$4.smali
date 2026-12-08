.class Lru/stalker/hub/HubActivity$4;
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

    .line 197
    iput-object p1, p0, Lru/stalker/hub/HubActivity$4;->this$0:Lru/stalker/hub/HubActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 199
    iget-object v0, p0, Lru/stalker/hub/HubActivity$4;->this$0:Lru/stalker/hub/HubActivity;

    invoke-static {v0}, Lru/stalker/hub/HubActivity;->-$$Nest$mfetchOnline(Lru/stalker/hub/HubActivity;)V

    .line 200
    iget-object v0, p0, Lru/stalker/hub/HubActivity$4;->this$0:Lru/stalker/hub/HubActivity;

    invoke-static {v0}, Lru/stalker/hub/HubActivity;->-$$Nest$fgetui(Lru/stalker/hub/HubActivity;)Landroid/os/Handler;

    move-result-object v0

    const-wide/32 v1, 0xea60

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
