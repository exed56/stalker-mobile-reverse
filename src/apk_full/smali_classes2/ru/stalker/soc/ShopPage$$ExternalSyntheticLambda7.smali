.class public final synthetic Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda7;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/ShopPage;

.field public final synthetic f$1:J


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/ShopPage;J)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda7;->f$0:Lru/stalker/soc/ShopPage;

    iput-wide p2, p0, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda7;->f$1:J

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda7;->f$0:Lru/stalker/soc/ShopPage;

    iget-wide v1, p0, Lru/stalker/soc/ShopPage$$ExternalSyntheticLambda7;->f$1:J

    invoke-virtual {v0, v1, v2}, Lru/stalker/soc/ShopPage;->lambda$reload$5$ru-stalker-soc-ShopPage(J)V

    return-void
.end method
