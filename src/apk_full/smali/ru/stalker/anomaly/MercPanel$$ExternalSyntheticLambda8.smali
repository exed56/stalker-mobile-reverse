.class public final synthetic Lru/stalker/anomaly/MercPanel$$ExternalSyntheticLambda8;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/MercPanel;

.field public final synthetic f$1:Lru/stalker/anomaly/ShopApi$Reply;

.field public final synthetic f$2:J

.field public final synthetic f$3:I

.field public final synthetic f$4:Ljava/lang/String;

.field public final synthetic f$5:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/MercPanel;Lru/stalker/anomaly/ShopApi$Reply;JILjava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/MercPanel$$ExternalSyntheticLambda8;->f$0:Lru/stalker/anomaly/MercPanel;

    iput-object p2, p0, Lru/stalker/anomaly/MercPanel$$ExternalSyntheticLambda8;->f$1:Lru/stalker/anomaly/ShopApi$Reply;

    iput-wide p3, p0, Lru/stalker/anomaly/MercPanel$$ExternalSyntheticLambda8;->f$2:J

    iput p5, p0, Lru/stalker/anomaly/MercPanel$$ExternalSyntheticLambda8;->f$3:I

    iput-object p6, p0, Lru/stalker/anomaly/MercPanel$$ExternalSyntheticLambda8;->f$4:Ljava/lang/String;

    iput-object p7, p0, Lru/stalker/anomaly/MercPanel$$ExternalSyntheticLambda8;->f$5:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/MercPanel$$ExternalSyntheticLambda8;->f$0:Lru/stalker/anomaly/MercPanel;

    iget-object v1, p0, Lru/stalker/anomaly/MercPanel$$ExternalSyntheticLambda8;->f$1:Lru/stalker/anomaly/ShopApi$Reply;

    iget-wide v2, p0, Lru/stalker/anomaly/MercPanel$$ExternalSyntheticLambda8;->f$2:J

    iget v4, p0, Lru/stalker/anomaly/MercPanel$$ExternalSyntheticLambda8;->f$3:I

    iget-object v5, p0, Lru/stalker/anomaly/MercPanel$$ExternalSyntheticLambda8;->f$4:Ljava/lang/String;

    iget-object v6, p0, Lru/stalker/anomaly/MercPanel$$ExternalSyntheticLambda8;->f$5:Ljava/lang/String;

    invoke-virtual/range {v0 .. v6}, Lru/stalker/anomaly/MercPanel;->lambda$hire$6$ru-stalker-anomaly-MercPanel(Lru/stalker/anomaly/ShopApi$Reply;JILjava/lang/String;Ljava/lang/String;)V

    return-void
.end method
