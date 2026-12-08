.class public final synthetic Lru/stalker/ts/ShopPage$$ExternalSyntheticLambda27;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/ts/ShopPage;

.field public final synthetic f$1:Ljava/io/File;

.field public final synthetic f$2:I

.field public final synthetic f$3:J

.field public final synthetic f$4:Z


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ts/ShopPage;Ljava/io/File;IJZ)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ts/ShopPage$$ExternalSyntheticLambda27;->f$0:Lru/stalker/ts/ShopPage;

    iput-object p2, p0, Lru/stalker/ts/ShopPage$$ExternalSyntheticLambda27;->f$1:Ljava/io/File;

    iput p3, p0, Lru/stalker/ts/ShopPage$$ExternalSyntheticLambda27;->f$2:I

    iput-wide p4, p0, Lru/stalker/ts/ShopPage$$ExternalSyntheticLambda27;->f$3:J

    iput-boolean p6, p0, Lru/stalker/ts/ShopPage$$ExternalSyntheticLambda27;->f$4:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 6

    .line 0
    iget-object v0, p0, Lru/stalker/ts/ShopPage$$ExternalSyntheticLambda27;->f$0:Lru/stalker/ts/ShopPage;

    iget-object v1, p0, Lru/stalker/ts/ShopPage$$ExternalSyntheticLambda27;->f$1:Ljava/io/File;

    iget v2, p0, Lru/stalker/ts/ShopPage$$ExternalSyntheticLambda27;->f$2:I

    iget-wide v3, p0, Lru/stalker/ts/ShopPage$$ExternalSyntheticLambda27;->f$3:J

    iget-boolean v5, p0, Lru/stalker/ts/ShopPage$$ExternalSyntheticLambda27;->f$4:Z

    invoke-virtual/range {v0 .. v5}, Lru/stalker/ts/ShopPage;->lambda$refreshWallet$17$ru-stalker-ts-ShopPage(Ljava/io/File;IJZ)V

    return-void
.end method
