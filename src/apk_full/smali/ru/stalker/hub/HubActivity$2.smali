.class Lru/stalker/hub/HubActivity$2;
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

    .line 164
    iput-object p1, p0, Lru/stalker/hub/HubActivity$2;->this$0:Lru/stalker/hub/HubActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public run()V
    .locals 3

    .line 166
    iget-object v0, p0, Lru/stalker/hub/HubActivity$2;->this$0:Lru/stalker/hub/HubActivity;

    invoke-static {v0}, Lru/stalker/hub/HubActivity;->-$$Nest$fgetnewsTurn(Lru/stalker/hub/HubActivity;)Z

    move-result v1

    xor-int/lit8 v1, v1, 0x1

    invoke-static {v0, v1}, Lru/stalker/hub/HubActivity;->-$$Nest$fputnewsTurn(Lru/stalker/hub/HubActivity;Z)V

    .line 167
    iget-object v0, p0, Lru/stalker/hub/HubActivity$2;->this$0:Lru/stalker/hub/HubActivity;

    invoke-static {v0}, Lru/stalker/hub/HubActivity;->-$$Nest$mapplyPromo(Lru/stalker/hub/HubActivity;)V

    .line 168
    iget-object v0, p0, Lru/stalker/hub/HubActivity$2;->this$0:Lru/stalker/hub/HubActivity;

    invoke-static {v0}, Lru/stalker/hub/HubActivity;->-$$Nest$fgetui(Lru/stalker/hub/HubActivity;)Landroid/os/Handler;

    move-result-object v0

    const-wide/16 v1, 0x1f40

    invoke-virtual {v0, p0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method
