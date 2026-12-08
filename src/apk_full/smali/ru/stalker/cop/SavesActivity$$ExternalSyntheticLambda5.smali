.class public final synthetic Lru/stalker/cop/SavesActivity$$ExternalSyntheticLambda5;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/SavesActivity;

.field public final synthetic f$1:Lru/stalker/cop/SavesActivity$Item;

.field public final synthetic f$2:Landroid/graphics/Bitmap;

.field public final synthetic f$3:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/SavesActivity;Lru/stalker/cop/SavesActivity$Item;Landroid/graphics/Bitmap;Ljava/lang/Runnable;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/SavesActivity$$ExternalSyntheticLambda5;->f$0:Lru/stalker/cop/SavesActivity;

    iput-object p2, p0, Lru/stalker/cop/SavesActivity$$ExternalSyntheticLambda5;->f$1:Lru/stalker/cop/SavesActivity$Item;

    iput-object p3, p0, Lru/stalker/cop/SavesActivity$$ExternalSyntheticLambda5;->f$2:Landroid/graphics/Bitmap;

    iput-object p4, p0, Lru/stalker/cop/SavesActivity$$ExternalSyntheticLambda5;->f$3:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/cop/SavesActivity$$ExternalSyntheticLambda5;->f$0:Lru/stalker/cop/SavesActivity;

    iget-object v1, p0, Lru/stalker/cop/SavesActivity$$ExternalSyntheticLambda5;->f$1:Lru/stalker/cop/SavesActivity$Item;

    iget-object v2, p0, Lru/stalker/cop/SavesActivity$$ExternalSyntheticLambda5;->f$2:Landroid/graphics/Bitmap;

    iget-object v3, p0, Lru/stalker/cop/SavesActivity$$ExternalSyntheticLambda5;->f$3:Ljava/lang/Runnable;

    invoke-virtual {v0, v1, v2, v3}, Lru/stalker/cop/SavesActivity;->lambda$thumb$10$ru-stalker-cop-SavesActivity(Lru/stalker/cop/SavesActivity$Item;Landroid/graphics/Bitmap;Ljava/lang/Runnable;)V

    return-void
.end method
