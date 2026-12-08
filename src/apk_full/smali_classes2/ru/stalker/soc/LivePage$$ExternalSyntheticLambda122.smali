.class public final synthetic Lru/stalker/soc/LivePage$$ExternalSyntheticLambda122;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/LivePage;

.field public final synthetic f$1:J


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/LivePage;J)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/LivePage$$ExternalSyntheticLambda122;->f$0:Lru/stalker/soc/LivePage;

    iput-wide p2, p0, Lru/stalker/soc/LivePage$$ExternalSyntheticLambda122;->f$1:J

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/soc/LivePage$$ExternalSyntheticLambda122;->f$0:Lru/stalker/soc/LivePage;

    iget-wide v1, p0, Lru/stalker/soc/LivePage$$ExternalSyntheticLambda122;->f$1:J

    invoke-virtual {v0, v1, v2}, Lru/stalker/soc/LivePage;->lambda$load$4$ru-stalker-soc-LivePage(J)V

    return-void
.end method
