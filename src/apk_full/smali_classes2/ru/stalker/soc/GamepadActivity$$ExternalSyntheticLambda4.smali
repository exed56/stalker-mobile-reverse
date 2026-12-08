.class public final synthetic Lru/stalker/soc/GamepadActivity$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/CompoundButton$OnCheckedChangeListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/GamepadActivity;

.field public final synthetic f$1:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/GamepadActivity;Ljava/io/File;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/GamepadActivity$$ExternalSyntheticLambda4;->f$0:Lru/stalker/soc/GamepadActivity;

    iput-object p2, p0, Lru/stalker/soc/GamepadActivity$$ExternalSyntheticLambda4;->f$1:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final onCheckedChanged(Landroid/widget/CompoundButton;Z)V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/soc/GamepadActivity$$ExternalSyntheticLambda4;->f$0:Lru/stalker/soc/GamepadActivity;

    iget-object v1, p0, Lru/stalker/soc/GamepadActivity$$ExternalSyntheticLambda4;->f$1:Ljava/io/File;

    invoke-virtual {v0, v1, p1, p2}, Lru/stalker/soc/GamepadActivity;->lambda$onCreate$4$ru-stalker-soc-GamepadActivity(Ljava/io/File;Landroid/widget/CompoundButton;Z)V

    return-void
.end method
