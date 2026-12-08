.class public final synthetic Lru/stalker/soc/LivePage$$ExternalSyntheticLambda106;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/soc/LivePage$Done;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/LivePage;

.field public final synthetic f$1:[Z

.field public final synthetic f$2:Lru/stalker/soc/LiveArt$Plate;

.field public final synthetic f$3:Z


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/LivePage;[ZLru/stalker/soc/LiveArt$Plate;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/LivePage$$ExternalSyntheticLambda106;->f$0:Lru/stalker/soc/LivePage;

    iput-object p2, p0, Lru/stalker/soc/LivePage$$ExternalSyntheticLambda106;->f$1:[Z

    iput-object p3, p0, Lru/stalker/soc/LivePage$$ExternalSyntheticLambda106;->f$2:Lru/stalker/soc/LiveArt$Plate;

    iput-boolean p4, p0, Lru/stalker/soc/LivePage$$ExternalSyntheticLambda106;->f$3:Z

    return-void
.end method


# virtual methods
.method public final run(Lru/stalker/soc/ShopApi$Reply;)V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/soc/LivePage$$ExternalSyntheticLambda106;->f$0:Lru/stalker/soc/LivePage;

    iget-object v1, p0, Lru/stalker/soc/LivePage$$ExternalSyntheticLambda106;->f$1:[Z

    iget-object v2, p0, Lru/stalker/soc/LivePage$$ExternalSyntheticLambda106;->f$2:Lru/stalker/soc/LiveArt$Plate;

    iget-boolean v3, p0, Lru/stalker/soc/LivePage$$ExternalSyntheticLambda106;->f$3:Z

    invoke-virtual {v0, v1, v2, v3, p1}, Lru/stalker/soc/LivePage;->lambda$raidDialog$85$ru-stalker-soc-LivePage([ZLru/stalker/soc/LiveArt$Plate;ZLru/stalker/soc/ShopApi$Reply;)V

    return-void
.end method
