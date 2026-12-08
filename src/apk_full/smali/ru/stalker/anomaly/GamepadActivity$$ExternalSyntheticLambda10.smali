.class public final synthetic Lru/stalker/anomaly/GamepadActivity$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnKeyListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/GamepadActivity;

.field public final synthetic f$1:[Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/GamepadActivity;[Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/GamepadActivity$$ExternalSyntheticLambda10;->f$0:Lru/stalker/anomaly/GamepadActivity;

    iput-object p2, p0, Lru/stalker/anomaly/GamepadActivity$$ExternalSyntheticLambda10;->f$1:[Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final onKey(Landroid/content/DialogInterface;ILandroid/view/KeyEvent;)Z
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/GamepadActivity$$ExternalSyntheticLambda10;->f$0:Lru/stalker/anomaly/GamepadActivity;

    iget-object v1, p0, Lru/stalker/anomaly/GamepadActivity$$ExternalSyntheticLambda10;->f$1:[Ljava/lang/String;

    invoke-virtual {v0, v1, p1, p2, p3}, Lru/stalker/anomaly/GamepadActivity;->lambda$capture$11$ru-stalker-anomaly-GamepadActivity([Ljava/lang/String;Landroid/content/DialogInterface;ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method
