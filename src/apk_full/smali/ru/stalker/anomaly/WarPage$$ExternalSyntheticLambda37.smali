.class public final synthetic Lru/stalker/anomaly/WarPage$$ExternalSyntheticLambda37;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/anomaly/WarPage$Callback;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/WarPage;

.field public final synthetic f$1:Landroid/widget/TextView;

.field public final synthetic f$2:Landroid/app/Dialog;

.field public final synthetic f$3:Z


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/WarPage;Landroid/widget/TextView;Landroid/app/Dialog;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/WarPage$$ExternalSyntheticLambda37;->f$0:Lru/stalker/anomaly/WarPage;

    iput-object p2, p0, Lru/stalker/anomaly/WarPage$$ExternalSyntheticLambda37;->f$1:Landroid/widget/TextView;

    iput-object p3, p0, Lru/stalker/anomaly/WarPage$$ExternalSyntheticLambda37;->f$2:Landroid/app/Dialog;

    iput-boolean p4, p0, Lru/stalker/anomaly/WarPage$$ExternalSyntheticLambda37;->f$3:Z

    return-void
.end method


# virtual methods
.method public final done(Lru/stalker/anomaly/ShopApi$Reply;)V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/WarPage$$ExternalSyntheticLambda37;->f$0:Lru/stalker/anomaly/WarPage;

    iget-object v1, p0, Lru/stalker/anomaly/WarPage$$ExternalSyntheticLambda37;->f$1:Landroid/widget/TextView;

    iget-object v2, p0, Lru/stalker/anomaly/WarPage$$ExternalSyntheticLambda37;->f$2:Landroid/app/Dialog;

    iget-boolean v3, p0, Lru/stalker/anomaly/WarPage$$ExternalSyntheticLambda37;->f$3:Z

    invoke-virtual {v0, v1, v2, v3, p1}, Lru/stalker/anomaly/WarPage;->lambda$challenge$49$ru-stalker-anomaly-WarPage(Landroid/widget/TextView;Landroid/app/Dialog;ZLru/stalker/anomaly/ShopApi$Reply;)V

    return-void
.end method
