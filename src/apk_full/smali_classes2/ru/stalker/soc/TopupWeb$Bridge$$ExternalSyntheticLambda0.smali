.class public final synthetic Lru/stalker/soc/TopupWeb$Bridge$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/soc/TopupWeb$Reply;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/TopupWeb$Bridge;

.field public final synthetic f$1:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/TopupWeb$Bridge;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/TopupWeb$Bridge$$ExternalSyntheticLambda0;->f$0:Lru/stalker/soc/TopupWeb$Bridge;

    iput-object p2, p0, Lru/stalker/soc/TopupWeb$Bridge$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final reply(ILjava/lang/String;)V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/soc/TopupWeb$Bridge$$ExternalSyntheticLambda0;->f$0:Lru/stalker/soc/TopupWeb$Bridge;

    iget-object v1, p0, Lru/stalker/soc/TopupWeb$Bridge$$ExternalSyntheticLambda0;->f$1:Ljava/lang/String;

    invoke-virtual {v0, v1, p1, p2}, Lru/stalker/soc/TopupWeb$Bridge;->lambda$get$2$ru-stalker-soc-TopupWeb$Bridge(Ljava/lang/String;ILjava/lang/String;)V

    return-void
.end method
