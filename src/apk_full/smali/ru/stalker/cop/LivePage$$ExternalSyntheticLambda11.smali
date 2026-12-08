.class public final synthetic Lru/stalker/cop/LivePage$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/LivePage;

.field public final synthetic f$1:Z


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/LivePage;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/LivePage$$ExternalSyntheticLambda11;->f$0:Lru/stalker/cop/LivePage;

    iput-boolean p2, p0, Lru/stalker/cop/LivePage$$ExternalSyntheticLambda11;->f$1:Z

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/cop/LivePage$$ExternalSyntheticLambda11;->f$0:Lru/stalker/cop/LivePage;

    iget-boolean v1, p0, Lru/stalker/cop/LivePage$$ExternalSyntheticLambda11;->f$1:Z

    invoke-virtual {v0, v1, p1}, Lru/stalker/cop/LivePage;->lambda$buildGuide$94$ru-stalker-cop-LivePage(ZLandroid/view/View;)V

    return-void
.end method
