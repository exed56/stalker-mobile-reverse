.class public final synthetic Lru/stalker/anomaly/ShopPage$6$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/ShopPage$6;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/io/File;

.field public final synthetic f$4:Ljava/util/function/Consumer;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/ShopPage$6;ZLjava/lang/String;Ljava/io/File;Ljava/util/function/Consumer;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/ShopPage$6$$ExternalSyntheticLambda0;->f$0:Lru/stalker/anomaly/ShopPage$6;

    iput-boolean p2, p0, Lru/stalker/anomaly/ShopPage$6$$ExternalSyntheticLambda0;->f$1:Z

    iput-object p3, p0, Lru/stalker/anomaly/ShopPage$6$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lru/stalker/anomaly/ShopPage$6$$ExternalSyntheticLambda0;->f$3:Ljava/io/File;

    iput-object p5, p0, Lru/stalker/anomaly/ShopPage$6$$ExternalSyntheticLambda0;->f$4:Ljava/util/function/Consumer;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/ShopPage$6$$ExternalSyntheticLambda0;->f$0:Lru/stalker/anomaly/ShopPage$6;

    iget-boolean v1, p0, Lru/stalker/anomaly/ShopPage$6$$ExternalSyntheticLambda0;->f$1:Z

    iget-object v2, p0, Lru/stalker/anomaly/ShopPage$6$$ExternalSyntheticLambda0;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lru/stalker/anomaly/ShopPage$6$$ExternalSyntheticLambda0;->f$3:Ljava/io/File;

    iget-object v4, p0, Lru/stalker/anomaly/ShopPage$6$$ExternalSyntheticLambda0;->f$4:Ljava/util/function/Consumer;

    invoke-virtual {v0, v1, v2, v3, v4}, Lru/stalker/anomaly/ShopPage$6;->lambda$daily$1$ru-stalker-anomaly-ShopPage$6(ZLjava/lang/String;Ljava/io/File;Ljava/util/function/Consumer;)V

    return-void
.end method
