.class public final synthetic Lru/stalker/cop/WarPage$$ExternalSyntheticLambda21;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:[Z

.field public final synthetic f$1:Landroid/widget/TextView;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>([ZLandroid/widget/TextView;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda21;->f$0:[Z

    iput-object p2, p0, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda21;->f$1:Landroid/widget/TextView;

    iput p3, p0, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda21;->f$2:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda21;->f$0:[Z

    iget-object v1, p0, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda21;->f$1:Landroid/widget/TextView;

    iget v2, p0, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda21;->f$2:I

    invoke-static {v0, v1, v2}, Lru/stalker/cop/WarPage;->lambda$pickMercs$64([ZLandroid/widget/TextView;I)V

    return-void
.end method
