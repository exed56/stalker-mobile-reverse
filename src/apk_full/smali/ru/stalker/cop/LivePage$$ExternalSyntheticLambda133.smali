.class public final synthetic Lru/stalker/cop/LivePage$$ExternalSyntheticLambda133;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/cop/LivePage$Done;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/LivePage;

.field public final synthetic f$1:[Z

.field public final synthetic f$2:I

.field public final synthetic f$3:I


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/LivePage;[ZII)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/LivePage$$ExternalSyntheticLambda133;->f$0:Lru/stalker/cop/LivePage;

    iput-object p2, p0, Lru/stalker/cop/LivePage$$ExternalSyntheticLambda133;->f$1:[Z

    iput p3, p0, Lru/stalker/cop/LivePage$$ExternalSyntheticLambda133;->f$2:I

    iput p4, p0, Lru/stalker/cop/LivePage$$ExternalSyntheticLambda133;->f$3:I

    return-void
.end method


# virtual methods
.method public final run(Lru/stalker/cop/ShopApi$Reply;)V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/cop/LivePage$$ExternalSyntheticLambda133;->f$0:Lru/stalker/cop/LivePage;

    iget-object v1, p0, Lru/stalker/cop/LivePage$$ExternalSyntheticLambda133;->f$1:[Z

    iget v2, p0, Lru/stalker/cop/LivePage$$ExternalSyntheticLambda133;->f$2:I

    iget v3, p0, Lru/stalker/cop/LivePage$$ExternalSyntheticLambda133;->f$3:I

    invoke-virtual {v0, v1, v2, v3, p1}, Lru/stalker/cop/LivePage;->lambda$rateDialog$66$ru-stalker-cop-LivePage([ZIILru/stalker/cop/ShopApi$Reply;)V

    return-void
.end method
