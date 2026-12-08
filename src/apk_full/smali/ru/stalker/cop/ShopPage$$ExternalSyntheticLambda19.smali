.class public final synthetic Lru/stalker/cop/ShopPage$$ExternalSyntheticLambda19;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/ShopPage;

.field public final synthetic f$1:Ljava/io/File;

.field public final synthetic f$2:Ljava/util/Map;

.field public final synthetic f$3:Ljava/util/Map;

.field public final synthetic f$4:I

.field public final synthetic f$5:Ljava/util/List;

.field public final synthetic f$6:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/ShopPage;Ljava/io/File;Ljava/util/Map;Ljava/util/Map;ILjava/util/List;Ljava/util/List;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/ShopPage$$ExternalSyntheticLambda19;->f$0:Lru/stalker/cop/ShopPage;

    iput-object p2, p0, Lru/stalker/cop/ShopPage$$ExternalSyntheticLambda19;->f$1:Ljava/io/File;

    iput-object p3, p0, Lru/stalker/cop/ShopPage$$ExternalSyntheticLambda19;->f$2:Ljava/util/Map;

    iput-object p4, p0, Lru/stalker/cop/ShopPage$$ExternalSyntheticLambda19;->f$3:Ljava/util/Map;

    iput p5, p0, Lru/stalker/cop/ShopPage$$ExternalSyntheticLambda19;->f$4:I

    iput-object p6, p0, Lru/stalker/cop/ShopPage$$ExternalSyntheticLambda19;->f$5:Ljava/util/List;

    iput-object p7, p0, Lru/stalker/cop/ShopPage$$ExternalSyntheticLambda19;->f$6:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    .line 0
    iget-object v0, p0, Lru/stalker/cop/ShopPage$$ExternalSyntheticLambda19;->f$0:Lru/stalker/cop/ShopPage;

    iget-object v1, p0, Lru/stalker/cop/ShopPage$$ExternalSyntheticLambda19;->f$1:Ljava/io/File;

    iget-object v2, p0, Lru/stalker/cop/ShopPage$$ExternalSyntheticLambda19;->f$2:Ljava/util/Map;

    iget-object v3, p0, Lru/stalker/cop/ShopPage$$ExternalSyntheticLambda19;->f$3:Ljava/util/Map;

    iget v4, p0, Lru/stalker/cop/ShopPage$$ExternalSyntheticLambda19;->f$4:I

    iget-object v5, p0, Lru/stalker/cop/ShopPage$$ExternalSyntheticLambda19;->f$5:Ljava/util/List;

    iget-object v6, p0, Lru/stalker/cop/ShopPage$$ExternalSyntheticLambda19;->f$6:Ljava/util/List;

    invoke-virtual/range {v0 .. v6}, Lru/stalker/cop/ShopPage;->lambda$parseArmory$47$ru-stalker-cop-ShopPage(Ljava/io/File;Ljava/util/Map;Ljava/util/Map;ILjava/util/List;Ljava/util/List;)V

    return-void
.end method
