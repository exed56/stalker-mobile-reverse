.class public final synthetic Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda30;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/PixelCopy$OnPixelCopyFinishedListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/GameActivity;

.field public final synthetic f$1:Landroid/graphics/Bitmap;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/GameActivity;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda30;->f$0:Lru/stalker/soc/GameActivity;

    iput-object p2, p0, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda30;->f$1:Landroid/graphics/Bitmap;

    return-void
.end method


# virtual methods
.method public final onPixelCopyFinished(I)V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda30;->f$0:Lru/stalker/soc/GameActivity;

    iget-object v1, p0, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda30;->f$1:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1, p1}, Lru/stalker/soc/GameActivity;->lambda$captureFrame$1$ru-stalker-soc-GameActivity(Landroid/graphics/Bitmap;I)V

    return-void
.end method
