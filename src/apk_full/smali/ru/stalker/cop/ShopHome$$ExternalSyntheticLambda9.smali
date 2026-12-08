.class public final synthetic Lru/stalker/cop/ShopHome$$ExternalSyntheticLambda9;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field public final synthetic f$0:Z


# direct methods
.method public synthetic constructor <init>(Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-boolean p1, p0, Lru/stalker/cop/ShopHome$$ExternalSyntheticLambda9;->f$0:Z

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1

    .line 0
    iget-boolean v0, p0, Lru/stalker/cop/ShopHome$$ExternalSyntheticLambda9;->f$0:Z

    check-cast p1, Lru/stalker/cop/ShopPage$Item;

    check-cast p2, Lru/stalker/cop/ShopPage$Item;

    invoke-static {v0, p1, p2}, Lru/stalker/cop/ShopHome;->lambda$top$4(ZLru/stalker/cop/ShopPage$Item;Lru/stalker/cop/ShopPage$Item;)I

    move-result p1

    return p1
.end method
