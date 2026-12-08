.class public final synthetic Lru/stalker/hub/HubNews$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/content/DialogInterface$OnShowListener;


# instance fields
.field public final synthetic f$0:Landroid/view/Window;

.field public final synthetic f$1:Landroid/widget/FrameLayout;


# direct methods
.method public synthetic constructor <init>(Landroid/view/Window;Landroid/widget/FrameLayout;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/hub/HubNews$$ExternalSyntheticLambda5;->f$0:Landroid/view/Window;

    iput-object p2, p0, Lru/stalker/hub/HubNews$$ExternalSyntheticLambda5;->f$1:Landroid/widget/FrameLayout;

    return-void
.end method


# virtual methods
.method public final onShow(Landroid/content/DialogInterface;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/hub/HubNews$$ExternalSyntheticLambda5;->f$0:Landroid/view/Window;

    iget-object v1, p0, Lru/stalker/hub/HubNews$$ExternalSyntheticLambda5;->f$1:Landroid/widget/FrameLayout;

    invoke-static {v0, v1, p1}, Lru/stalker/hub/HubNews;->lambda$show$8(Landroid/view/Window;Landroid/widget/FrameLayout;Landroid/content/DialogInterface;)V

    return-void
.end method
