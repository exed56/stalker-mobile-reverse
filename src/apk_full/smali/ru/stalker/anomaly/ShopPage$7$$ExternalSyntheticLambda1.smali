.class public final synthetic Lru/stalker/anomaly/ShopPage$7$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/ShopPage$7;

.field public final synthetic f$1:Ljava/io/File;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Lru/stalker/anomaly/TopupWeb$Reply;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/ShopPage$7;Ljava/io/File;Ljava/lang/String;Lru/stalker/anomaly/TopupWeb$Reply;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/ShopPage$7$$ExternalSyntheticLambda1;->f$0:Lru/stalker/anomaly/ShopPage$7;

    iput-object p2, p0, Lru/stalker/anomaly/ShopPage$7$$ExternalSyntheticLambda1;->f$1:Ljava/io/File;

    iput-object p3, p0, Lru/stalker/anomaly/ShopPage$7$$ExternalSyntheticLambda1;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lru/stalker/anomaly/ShopPage$7$$ExternalSyntheticLambda1;->f$3:Lru/stalker/anomaly/TopupWeb$Reply;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/ShopPage$7$$ExternalSyntheticLambda1;->f$0:Lru/stalker/anomaly/ShopPage$7;

    iget-object v1, p0, Lru/stalker/anomaly/ShopPage$7$$ExternalSyntheticLambda1;->f$1:Ljava/io/File;

    iget-object v2, p0, Lru/stalker/anomaly/ShopPage$7$$ExternalSyntheticLambda1;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lru/stalker/anomaly/ShopPage$7$$ExternalSyntheticLambda1;->f$3:Lru/stalker/anomaly/TopupWeb$Reply;

    invoke-virtual {v0, v1, v2, v3}, Lru/stalker/anomaly/ShopPage$7;->lambda$get$1$ru-stalker-anomaly-ShopPage$7(Ljava/io/File;Ljava/lang/String;Lru/stalker/anomaly/TopupWeb$Reply;)V

    return-void
.end method
