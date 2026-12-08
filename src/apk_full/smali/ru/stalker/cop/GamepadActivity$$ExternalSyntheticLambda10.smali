.class public final synthetic Lru/stalker/cop/GamepadActivity$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnGenericMotionListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/GamepadActivity;

.field public final synthetic f$1:[Ljava/lang/String;

.field public final synthetic f$2:Landroid/app/AlertDialog;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/GamepadActivity;[Ljava/lang/String;Landroid/app/AlertDialog;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/GamepadActivity$$ExternalSyntheticLambda10;->f$0:Lru/stalker/cop/GamepadActivity;

    iput-object p2, p0, Lru/stalker/cop/GamepadActivity$$ExternalSyntheticLambda10;->f$1:[Ljava/lang/String;

    iput-object p3, p0, Lru/stalker/cop/GamepadActivity$$ExternalSyntheticLambda10;->f$2:Landroid/app/AlertDialog;

    return-void
.end method


# virtual methods
.method public final onGenericMotion(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/cop/GamepadActivity$$ExternalSyntheticLambda10;->f$0:Lru/stalker/cop/GamepadActivity;

    iget-object v1, p0, Lru/stalker/cop/GamepadActivity$$ExternalSyntheticLambda10;->f$1:[Ljava/lang/String;

    iget-object v2, p0, Lru/stalker/cop/GamepadActivity$$ExternalSyntheticLambda10;->f$2:Landroid/app/AlertDialog;

    invoke-virtual {v0, v1, v2, p1, p2}, Lru/stalker/cop/GamepadActivity;->lambda$capture$12$ru-stalker-cop-GamepadActivity([Ljava/lang/String;Landroid/app/AlertDialog;Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
