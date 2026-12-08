.class public final synthetic Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda20;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/ShopPage;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:I

.field public final synthetic f$4:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/ShopPage;Ljava/lang/String;Ljava/lang/String;ILjava/io/File;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda20;->f$0:Lru/stalker/anomaly/ShopPage;

    iput-object p2, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda20;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda20;->f$2:Ljava/lang/String;

    iput p4, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda20;->f$3:I

    iput-object p5, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda20;->f$4:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda20;->f$0:Lru/stalker/anomaly/ShopPage;

    iget-object v1, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda20;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda20;->f$2:Ljava/lang/String;

    iget v3, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda20;->f$3:I

    iget-object v4, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda20;->f$4:Ljava/io/File;

    invoke-virtual {v0, v1, v2, v3, v4}, Lru/stalker/anomaly/ShopPage;->lambda$topup$66$ru-stalker-anomaly-ShopPage(Ljava/lang/String;Ljava/lang/String;ILjava/io/File;)V

    return-void
.end method
