.class public final synthetic Lru/stalker/soc/ZoneBackdrop$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/ZoneBackdrop;

.field public final synthetic f$1:I

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/ZoneBackdrop;II)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/ZoneBackdrop$$ExternalSyntheticLambda2;->f$0:Lru/stalker/soc/ZoneBackdrop;

    iput p2, p0, Lru/stalker/soc/ZoneBackdrop$$ExternalSyntheticLambda2;->f$1:I

    iput p3, p0, Lru/stalker/soc/ZoneBackdrop$$ExternalSyntheticLambda2;->f$2:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/soc/ZoneBackdrop$$ExternalSyntheticLambda2;->f$0:Lru/stalker/soc/ZoneBackdrop;

    iget v1, p0, Lru/stalker/soc/ZoneBackdrop$$ExternalSyntheticLambda2;->f$1:I

    iget v2, p0, Lru/stalker/soc/ZoneBackdrop$$ExternalSyntheticLambda2;->f$2:I

    invoke-virtual {v0, v1, v2}, Lru/stalker/soc/ZoneBackdrop;->lambda$load$1$ru-stalker-soc-ZoneBackdrop(II)V

    return-void
.end method
