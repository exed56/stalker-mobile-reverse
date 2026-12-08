.class public final synthetic Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda292;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/SocialPage;

.field public final synthetic f$1:I

.field public final synthetic f$2:Landroid/widget/LinearLayout;

.field public final synthetic f$3:Lru/stalker/cop/ShopApi$Reply;

.field public final synthetic f$4:Lru/stalker/cop/SocialViews$Plate;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/SocialPage;ILandroid/widget/LinearLayout;Lru/stalker/cop/ShopApi$Reply;Lru/stalker/cop/SocialViews$Plate;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda292;->f$0:Lru/stalker/cop/SocialPage;

    iput p2, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda292;->f$1:I

    iput-object p3, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda292;->f$2:Landroid/widget/LinearLayout;

    iput-object p4, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda292;->f$3:Lru/stalker/cop/ShopApi$Reply;

    iput-object p5, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda292;->f$4:Lru/stalker/cop/SocialViews$Plate;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda292;->f$0:Lru/stalker/cop/SocialPage;

    iget v1, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda292;->f$1:I

    iget-object v2, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda292;->f$2:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda292;->f$3:Lru/stalker/cop/ShopApi$Reply;

    iget-object v4, p0, Lru/stalker/cop/SocialPage$$ExternalSyntheticLambda292;->f$4:Lru/stalker/cop/SocialViews$Plate;

    invoke-virtual {v0, v1, v2, v3, v4}, Lru/stalker/cop/SocialPage;->lambda$previewShare$195$ru-stalker-cop-SocialPage(ILandroid/widget/LinearLayout;Lru/stalker/cop/ShopApi$Reply;Lru/stalker/cop/SocialViews$Plate;)V

    return-void
.end method
