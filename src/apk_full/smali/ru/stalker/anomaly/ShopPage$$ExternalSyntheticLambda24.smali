.class public final synthetic Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda24;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/ShopPage;

.field public final synthetic f$1:J

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/ShopPage;JLjava/lang/String;Ljava/lang/String;Ljava/util/List;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda24;->f$0:Lru/stalker/anomaly/ShopPage;

    iput-wide p2, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda24;->f$1:J

    iput-object p4, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda24;->f$2:Ljava/lang/String;

    iput-object p5, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda24;->f$3:Ljava/lang/String;

    iput-object p6, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda24;->f$4:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda24;->f$0:Lru/stalker/anomaly/ShopPage;

    iget-wide v1, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda24;->f$1:J

    iget-object v3, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda24;->f$2:Ljava/lang/String;

    iget-object v4, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda24;->f$3:Ljava/lang/String;

    iget-object v5, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda24;->f$4:Ljava/util/List;

    invoke-virtual/range {v0 .. v5}, Lru/stalker/anomaly/ShopPage;->lambda$reload$7$ru-stalker-anomaly-ShopPage(JLjava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    return-void
.end method
