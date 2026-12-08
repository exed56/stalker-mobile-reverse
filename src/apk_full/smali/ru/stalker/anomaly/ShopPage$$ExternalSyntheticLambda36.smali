.class public final synthetic Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda36;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/ShopPage;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Lru/stalker/anomaly/ShopPage$Item;

.field public final synthetic f$3:I

.field public final synthetic f$4:Ljava/io/File;

.field public final synthetic f$5:Landroid/widget/TextView;

.field public final synthetic f$6:J


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/ShopPage;Ljava/lang/String;Lru/stalker/anomaly/ShopPage$Item;ILjava/io/File;Landroid/widget/TextView;J)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda36;->f$0:Lru/stalker/anomaly/ShopPage;

    iput-object p2, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda36;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda36;->f$2:Lru/stalker/anomaly/ShopPage$Item;

    iput p4, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda36;->f$3:I

    iput-object p5, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda36;->f$4:Ljava/io/File;

    iput-object p6, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda36;->f$5:Landroid/widget/TextView;

    iput-wide p7, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda36;->f$6:J

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 8

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda36;->f$0:Lru/stalker/anomaly/ShopPage;

    iget-object v1, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda36;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda36;->f$2:Lru/stalker/anomaly/ShopPage$Item;

    iget v3, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda36;->f$3:I

    iget-object v4, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda36;->f$4:Ljava/io/File;

    iget-object v5, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda36;->f$5:Landroid/widget/TextView;

    iget-wide v6, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda36;->f$6:J

    invoke-virtual/range {v0 .. v7}, Lru/stalker/anomaly/ShopPage;->lambda$buy$45$ru-stalker-anomaly-ShopPage(Ljava/lang/String;Lru/stalker/anomaly/ShopPage$Item;ILjava/io/File;Landroid/widget/TextView;J)V

    return-void
.end method
