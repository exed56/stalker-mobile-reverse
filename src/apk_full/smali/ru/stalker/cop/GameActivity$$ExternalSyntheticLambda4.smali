.class public final synthetic Lru/stalker/cop/GameActivity$$ExternalSyntheticLambda4;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnTouchListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/GameActivity;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/GameActivity;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/GameActivity$$ExternalSyntheticLambda4;->f$0:Lru/stalker/cop/GameActivity;

    return-void
.end method


# virtual methods
.method public final onTouch(Landroid/view/View;Landroid/view/MotionEvent;)Z
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/cop/GameActivity$$ExternalSyntheticLambda4;->f$0:Lru/stalker/cop/GameActivity;

    invoke-virtual {v0, p1, p2}, Lru/stalker/cop/GameActivity;->lambda$hideUiForShot$3$ru-stalker-cop-GameActivity(Landroid/view/View;Landroid/view/MotionEvent;)Z

    move-result p1

    return p1
.end method
