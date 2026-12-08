.class public final synthetic Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/ShopPage;

.field public final synthetic f$1:I

.field public final synthetic f$2:J

.field public final synthetic f$3:Z


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/ShopPage;IJZ)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda0;->f$0:Lru/stalker/soc/ShopPage;

    iput p2, p0, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda0;->f$1:I

    iput-wide p3, p0, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda0;->f$2:J

    iput-boolean p5, p0, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda0;->f$3:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda0;->f$0:Lru/stalker/soc/ShopPage;

    iget v1, p0, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda0;->f$1:I

    iget-wide v2, p0, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda0;->f$2:J

    iget-boolean v4, p0, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda0;->f$3:Z

    invoke-virtual {v0, v1, v2, v3, v4}, Lru/stalker/soc/ShopPage;->lambda$refreshWallet$17$ru-stalker-soc-ShopPage(IJZ)V

    return-void
.end method
