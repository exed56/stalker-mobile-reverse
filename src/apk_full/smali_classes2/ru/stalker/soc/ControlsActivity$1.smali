.class Lru/stalker/soc/ControlsActivity$1;
.super Ljava/lang/Object;
.source "ControlsActivity.java"

# interfaces
.implements Lru/stalker/soc/ControlsPanel$Host;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/soc/ControlsActivity;->showPanel(I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/soc/ControlsActivity;


# direct methods
.method constructor <init>(Lru/stalker/soc/ControlsActivity;)V
    .locals 0

    .line 50
    iput-object p1, p0, Lru/stalker/soc/ControlsActivity$1;->this$0:Lru/stalker/soc/ControlsActivity;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public close(Z)V
    .locals 0

    .line 54
    iget-object p1, p0, Lru/stalker/soc/ControlsActivity$1;->this$0:Lru/stalker/soc/ControlsActivity;

    invoke-virtual {p1}, Lru/stalker/soc/ControlsActivity;->finish()V

    return-void
.end method

.method public editLayout(Z)V
    .locals 1

    .line 53
    iget-object v0, p0, Lru/stalker/soc/ControlsActivity$1;->this$0:Lru/stalker/soc/ControlsActivity;

    invoke-static {v0, p1}, Lru/stalker/soc/ControlsActivity;->-$$Nest$mstartEditor(Lru/stalker/soc/ControlsActivity;Z)V

    return-void
.end method

.method public gamepad()V
    .locals 4

    .line 55
    iget-object v0, p0, Lru/stalker/soc/ControlsActivity$1;->this$0:Lru/stalker/soc/ControlsActivity;

    new-instance v1, Landroid/content/Intent;

    iget-object v2, p0, Lru/stalker/soc/ControlsActivity$1;->this$0:Lru/stalker/soc/ControlsActivity;

    const-class v3, Lru/stalker/soc/GamepadActivity;

    invoke-direct {v1, v2, v3}, Landroid/content/Intent;-><init>(Landroid/content/Context;Ljava/lang/Class;)V

    invoke-virtual {v0, v1}, Lru/stalker/soc/ControlsActivity;->startActivity(Landroid/content/Intent;)V

    return-void
.end method

.method public schemeChanged()V
    .locals 0

    return-void
.end method

.method public settingsChanged()V
    .locals 0

    return-void
.end method
