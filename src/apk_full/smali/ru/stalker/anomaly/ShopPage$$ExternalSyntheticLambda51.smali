.class public final synthetic Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda51;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/ShopPage;

.field public final synthetic f$1:Landroid/widget/TextView;

.field public final synthetic f$2:Ljava/lang/CharSequence;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Ljava/io/File;

.field public final synthetic f$5:Lru/stalker/anomaly/ShopPacks$Pack;

.field public final synthetic f$6:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/ShopPage;Landroid/widget/TextView;Ljava/lang/CharSequence;Ljava/lang/String;Ljava/io/File;Lru/stalker/anomaly/ShopPacks$Pack;Ljava/lang/Runnable;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda51;->f$0:Lru/stalker/anomaly/ShopPage;

    iput-object p2, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda51;->f$1:Landroid/widget/TextView;

    iput-object p3, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda51;->f$2:Ljava/lang/CharSequence;

    iput-object p4, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda51;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda51;->f$4:Ljava/io/File;

    iput-object p6, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda51;->f$5:Lru/stalker/anomaly/ShopPacks$Pack;

    iput-object p7, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda51;->f$6:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda51;->f$0:Lru/stalker/anomaly/ShopPage;

    iget-object v1, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda51;->f$1:Landroid/widget/TextView;

    iget-object v2, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda51;->f$2:Ljava/lang/CharSequence;

    iget-object v3, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda51;->f$3:Ljava/lang/String;

    iget-object v4, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda51;->f$4:Ljava/io/File;

    iget-object v5, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda51;->f$5:Lru/stalker/anomaly/ShopPacks$Pack;

    iget-object v6, p0, Lru/stalker/anomaly/ShopPage$$ExternalSyntheticLambda51;->f$6:Ljava/lang/Runnable;

    invoke-virtual/range {v0 .. v6}, Lru/stalker/anomaly/ShopPage;->lambda$downloadThen$20$ru-stalker-anomaly-ShopPage(Landroid/widget/TextView;Ljava/lang/CharSequence;Ljava/lang/String;Ljava/io/File;Lru/stalker/anomaly/ShopPacks$Pack;Ljava/lang/Runnable;)V

    return-void
.end method
