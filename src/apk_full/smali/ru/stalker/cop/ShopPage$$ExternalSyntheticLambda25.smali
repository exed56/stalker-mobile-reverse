.class public final synthetic Lru/stalker/cop/ShopPage$$ExternalSyntheticLambda25;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/ShopPage;

.field public final synthetic f$1:Ljava/io/File;

.field public final synthetic f$2:Z

.field public final synthetic f$3:Lorg/json/JSONObject;

.field public final synthetic f$4:Ljava/util/Map;

.field public final synthetic f$5:[[I

.field public final synthetic f$6:Z


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/ShopPage;Ljava/io/File;ZLorg/json/JSONObject;Ljava/util/Map;[[IZ)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/ShopPage$$ExternalSyntheticLambda25;->f$0:Lru/stalker/cop/ShopPage;

    iput-object p2, p0, Lru/stalker/cop/ShopPage$$ExternalSyntheticLambda25;->f$1:Ljava/io/File;

    iput-boolean p3, p0, Lru/stalker/cop/ShopPage$$ExternalSyntheticLambda25;->f$2:Z

    iput-object p4, p0, Lru/stalker/cop/ShopPage$$ExternalSyntheticLambda25;->f$3:Lorg/json/JSONObject;

    iput-object p5, p0, Lru/stalker/cop/ShopPage$$ExternalSyntheticLambda25;->f$4:Ljava/util/Map;

    iput-object p6, p0, Lru/stalker/cop/ShopPage$$ExternalSyntheticLambda25;->f$5:[[I

    iput-boolean p7, p0, Lru/stalker/cop/ShopPage$$ExternalSyntheticLambda25;->f$6:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    .line 0
    iget-object v0, p0, Lru/stalker/cop/ShopPage$$ExternalSyntheticLambda25;->f$0:Lru/stalker/cop/ShopPage;

    iget-object v1, p0, Lru/stalker/cop/ShopPage$$ExternalSyntheticLambda25;->f$1:Ljava/io/File;

    iget-boolean v2, p0, Lru/stalker/cop/ShopPage$$ExternalSyntheticLambda25;->f$2:Z

    iget-object v3, p0, Lru/stalker/cop/ShopPage$$ExternalSyntheticLambda25;->f$3:Lorg/json/JSONObject;

    iget-object v4, p0, Lru/stalker/cop/ShopPage$$ExternalSyntheticLambda25;->f$4:Ljava/util/Map;

    iget-object v5, p0, Lru/stalker/cop/ShopPage$$ExternalSyntheticLambda25;->f$5:[[I

    iget-boolean v6, p0, Lru/stalker/cop/ShopPage$$ExternalSyntheticLambda25;->f$6:Z

    invoke-virtual/range {v0 .. v6}, Lru/stalker/cop/ShopPage;->lambda$loadServer$13$ru-stalker-cop-ShopPage(Ljava/io/File;ZLorg/json/JSONObject;Ljava/util/Map;[[IZ)V

    return-void
.end method
