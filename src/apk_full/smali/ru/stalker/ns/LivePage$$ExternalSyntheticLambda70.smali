.class public final synthetic Lru/stalker/ns/LivePage$$ExternalSyntheticLambda70;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/ns/LivePage;

.field public final synthetic f$1:I

.field public final synthetic f$2:[Lru/stalker/ns/LiveArt$Plate;

.field public final synthetic f$3:[I

.field public final synthetic f$4:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ns/LivePage;I[Lru/stalker/ns/LiveArt$Plate;[ILjava/lang/Runnable;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ns/LivePage$$ExternalSyntheticLambda70;->f$0:Lru/stalker/ns/LivePage;

    iput p2, p0, Lru/stalker/ns/LivePage$$ExternalSyntheticLambda70;->f$1:I

    iput-object p3, p0, Lru/stalker/ns/LivePage$$ExternalSyntheticLambda70;->f$2:[Lru/stalker/ns/LiveArt$Plate;

    iput-object p4, p0, Lru/stalker/ns/LivePage$$ExternalSyntheticLambda70;->f$3:[I

    iput-object p5, p0, Lru/stalker/ns/LivePage$$ExternalSyntheticLambda70;->f$4:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 6

    .line 0
    iget-object v0, p0, Lru/stalker/ns/LivePage$$ExternalSyntheticLambda70;->f$0:Lru/stalker/ns/LivePage;

    iget v1, p0, Lru/stalker/ns/LivePage$$ExternalSyntheticLambda70;->f$1:I

    iget-object v2, p0, Lru/stalker/ns/LivePage$$ExternalSyntheticLambda70;->f$2:[Lru/stalker/ns/LiveArt$Plate;

    iget-object v3, p0, Lru/stalker/ns/LivePage$$ExternalSyntheticLambda70;->f$3:[I

    iget-object v4, p0, Lru/stalker/ns/LivePage$$ExternalSyntheticLambda70;->f$4:Ljava/lang/Runnable;

    move-object v5, p1

    invoke-virtual/range {v0 .. v5}, Lru/stalker/ns/LivePage;->lambda$raidDialog$82$ru-stalker-ns-LivePage(I[Lru/stalker/ns/LiveArt$Plate;[ILjava/lang/Runnable;Landroid/view/View;)V

    return-void
.end method
