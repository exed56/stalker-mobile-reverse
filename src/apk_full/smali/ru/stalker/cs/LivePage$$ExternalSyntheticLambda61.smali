.class public final synthetic Lru/stalker/cs/LivePage$$ExternalSyntheticLambda61;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/cs/LivePage;

.field public final synthetic f$1:Lru/stalker/cs/LivePage$GuideCh;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cs/LivePage;Lru/stalker/cs/LivePage$GuideCh;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cs/LivePage$$ExternalSyntheticLambda61;->f$0:Lru/stalker/cs/LivePage;

    iput-object p2, p0, Lru/stalker/cs/LivePage$$ExternalSyntheticLambda61;->f$1:Lru/stalker/cs/LivePage$GuideCh;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/cs/LivePage$$ExternalSyntheticLambda61;->f$0:Lru/stalker/cs/LivePage;

    iget-object v1, p0, Lru/stalker/cs/LivePage$$ExternalSyntheticLambda61;->f$1:Lru/stalker/cs/LivePage$GuideCh;

    invoke-virtual {v0, v1, p1}, Lru/stalker/cs/LivePage;->lambda$buildGuide$93$ru-stalker-cs-LivePage(Lru/stalker/cs/LivePage$GuideCh;Landroid/view/View;)V

    return-void
.end method
