.class public final synthetic Lru/stalker/cop/ZoneBackdrop$$ExternalSyntheticLambda2;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/ZoneBackdrop;

.field public final synthetic f$1:I

.field public final synthetic f$2:I

.field public final synthetic f$3:Landroid/graphics/Bitmap;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/ZoneBackdrop;IILandroid/graphics/Bitmap;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/ZoneBackdrop$$ExternalSyntheticLambda2;->f$0:Lru/stalker/cop/ZoneBackdrop;

    iput p2, p0, Lru/stalker/cop/ZoneBackdrop$$ExternalSyntheticLambda2;->f$1:I

    iput p3, p0, Lru/stalker/cop/ZoneBackdrop$$ExternalSyntheticLambda2;->f$2:I

    iput-object p4, p0, Lru/stalker/cop/ZoneBackdrop$$ExternalSyntheticLambda2;->f$3:Landroid/graphics/Bitmap;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/cop/ZoneBackdrop$$ExternalSyntheticLambda2;->f$0:Lru/stalker/cop/ZoneBackdrop;

    iget v1, p0, Lru/stalker/cop/ZoneBackdrop$$ExternalSyntheticLambda2;->f$1:I

    iget v2, p0, Lru/stalker/cop/ZoneBackdrop$$ExternalSyntheticLambda2;->f$2:I

    iget-object v3, p0, Lru/stalker/cop/ZoneBackdrop$$ExternalSyntheticLambda2;->f$3:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1, v2, v3}, Lru/stalker/cop/ZoneBackdrop;->lambda$load$0$ru-stalker-cop-ZoneBackdrop(IILandroid/graphics/Bitmap;)V

    return-void
.end method
