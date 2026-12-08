.class Lru/stalker/hub/HubActivity$6;
.super Landroid/widget/FrameLayout;
.source "HubActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/hub/HubActivity;->buildRoot()Landroid/view/View;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/hub/HubActivity;


# direct methods
.method constructor <init>(Lru/stalker/hub/HubActivity;Landroid/content/Context;)V
    .locals 0

    .line 870
    iput-object p1, p0, Lru/stalker/hub/HubActivity$6;->this$0:Lru/stalker/hub/HubActivity;

    invoke-direct {p0, p2}, Landroid/widget/FrameLayout;-><init>(Landroid/content/Context;)V

    return-void
.end method

.method static synthetic lambda$onSizeChanged$0(Lru/stalker/hub/HubActivity;)V
    .locals 0

    .line 874
    invoke-static {p0}, Lru/stalker/hub/HubActivity;->-$$Nest$mrebuild(Lru/stalker/hub/HubActivity;)V

    return-void
.end method


# virtual methods
.method protected onSizeChanged(IIII)V
    .locals 0

    .line 873
    invoke-super {p0, p1, p2, p3, p4}, Landroid/widget/FrameLayout;->onSizeChanged(IIII)V

    .line 874
    iget-object p1, p0, Lru/stalker/hub/HubActivity$6;->this$0:Lru/stalker/hub/HubActivity;

    new-instance p2, Lru/stalker/hub/HubActivity$6$$ExternalSyntheticLambda0;

    invoke-direct {p2, p1}, Lru/stalker/hub/HubActivity$6$$ExternalSyntheticLambda0;-><init>(Lru/stalker/hub/HubActivity;)V

    invoke-virtual {p0, p2}, Lru/stalker/hub/HubActivity$6;->post(Ljava/lang/Runnable;)Z

    return-void
.end method
