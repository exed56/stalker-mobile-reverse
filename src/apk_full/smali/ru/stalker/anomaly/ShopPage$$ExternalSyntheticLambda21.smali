.class public final synthetic Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda21;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/ShopPage;

.field public final synthetic f$1:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/ShopPage;Ljava/io/File;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda21;->f$0:Lru/stalker/anomaly/ShopPage;

    iput-object p2, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda21;->f$1:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda21;->f$0:Lru/stalker/anomaly/ShopPage;

    iget-object v1, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda21;->f$1:Ljava/io/File;

    invoke-virtual {v0, v1}, Lru/stalker/anomaly/ShopPage;->lambda$loadServer$15$ru-stalker-anomaly-ShopPage(Ljava/io/File;)V

    return-void
.end method
