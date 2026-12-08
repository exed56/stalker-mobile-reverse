.class public final synthetic Lru/stalker/cop/ShopPage$$ExternalSyntheticLambda11;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/ShopPage;

.field public final synthetic f$1:Ljava/io/File;

.field public final synthetic f$2:J

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Ljava/lang/String;

.field public final synthetic f$5:Ljava/util/List;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/ShopPage;Ljava/io/File;JLjava/lang/String;Ljava/lang/String;Ljava/util/List;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/ShopPage$$ExternalSyntheticLambda11;->f$0:Lru/stalker/cop/ShopPage;

    iput-object p2, p0, Lru/stalker/cop/ShopPage$$ExternalSyntheticLambda11;->f$1:Ljava/io/File;

    iput-wide p3, p0, Lru/stalker/cop/ShopPage$$ExternalSyntheticLambda11;->f$2:J

    iput-object p5, p0, Lru/stalker/cop/ShopPage$$ExternalSyntheticLambda11;->f$3:Ljava/lang/String;

    iput-object p6, p0, Lru/stalker/cop/ShopPage$$ExternalSyntheticLambda11;->f$4:Ljava/lang/String;

    iput-object p7, p0, Lru/stalker/cop/ShopPage$$ExternalSyntheticLambda11;->f$5:Ljava/util/List;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    .line 0
    iget-object v0, p0, Lru/stalker/cop/ShopPage$$ExternalSyntheticLambda11;->f$0:Lru/stalker/cop/ShopPage;

    iget-object v1, p0, Lru/stalker/cop/ShopPage$$ExternalSyntheticLambda11;->f$1:Ljava/io/File;

    iget-wide v2, p0, Lru/stalker/cop/ShopPage$$ExternalSyntheticLambda11;->f$2:J

    iget-object v4, p0, Lru/stalker/cop/ShopPage$$ExternalSyntheticLambda11;->f$3:Ljava/lang/String;

    iget-object v5, p0, Lru/stalker/cop/ShopPage$$ExternalSyntheticLambda11;->f$4:Ljava/lang/String;

    iget-object v6, p0, Lru/stalker/cop/ShopPage$$ExternalSyntheticLambda11;->f$5:Ljava/util/List;

    invoke-virtual/range {v0 .. v6}, Lru/stalker/cop/ShopPage;->lambda$reload$6$ru-stalker-cop-ShopPage(Ljava/io/File;JLjava/lang/String;Ljava/lang/String;Ljava/util/List;)V

    return-void
.end method
