.class public final synthetic Lru/stalker/cop/ShopHome$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/ShopHome;

.field public final synthetic f$1:I


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/ShopHome;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/ShopHome$$ExternalSyntheticLambda10;->f$0:Lru/stalker/cop/ShopHome;

    iput p2, p0, Lru/stalker/cop/ShopHome$$ExternalSyntheticLambda10;->f$1:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/cop/ShopHome$$ExternalSyntheticLambda10;->f$0:Lru/stalker/cop/ShopHome;

    iget v1, p0, Lru/stalker/cop/ShopHome$$ExternalSyntheticLambda10;->f$1:I

    invoke-virtual {v0, v1}, Lru/stalker/cop/ShopHome;->lambda$top$5$ru-stalker-cop-ShopHome(I)V

    return-void
.end method
