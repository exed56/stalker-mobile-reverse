.class public final synthetic Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda46;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/ShopPage;

.field public final synthetic f$1:Ljava/io/File;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:[I

.field public final synthetic f$4:Z


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/ShopPage;Ljava/io/File;Ljava/lang/String;[IZ)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda46;->f$0:Lru/stalker/anomaly/ShopPage;

    iput-object p2, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda46;->f$1:Ljava/io/File;

    iput-object p3, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda46;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda46;->f$3:[I

    iput-boolean p5, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda46;->f$4:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda46;->f$0:Lru/stalker/anomaly/ShopPage;

    iget-object v1, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda46;->f$1:Ljava/io/File;

    iget-object v2, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda46;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda46;->f$3:[I

    iget-boolean v4, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda46;->f$4:Z

    invoke-virtual {v0, v1, v2, v3, v4}, Lru/stalker/anomaly/ShopPage;->lambda$refreshWallet$19$ru-stalker-anomaly-ShopPage(Ljava/io/File;Ljava/lang/String;[IZ)V

    return-void
.end method
