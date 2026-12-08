.class public final synthetic Lru/stalker/cop/GamepadActivity$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/GamepadActivity;

.field public final synthetic f$1:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/GamepadActivity;Ljava/io/File;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/GamepadActivity$$ExternalSyntheticLambda5;->f$0:Lru/stalker/cop/GamepadActivity;

    iput-object p2, p0, Lru/stalker/cop/GamepadActivity$$ExternalSyntheticLambda5;->f$1:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/cop/GamepadActivity$$ExternalSyntheticLambda5;->f$0:Lru/stalker/cop/GamepadActivity;

    iget-object v1, p0, Lru/stalker/cop/GamepadActivity$$ExternalSyntheticLambda5;->f$1:Ljava/io/File;

    invoke-virtual {v0, v1, p1, p2}, Lru/stalker/cop/GamepadActivity;->lambda$onCreate$5$ru-stalker-cop-GamepadActivity(Ljava/io/File;Landroid/widget/CompoundButton;Z)V

    return-void
.end method
