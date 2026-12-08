.class public final synthetic Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda436;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/ts/SocialPage;

.field public final synthetic f$1:I

.field public final synthetic f$2:Landroid/widget/LinearLayout;

.field public final synthetic f$3:Lru/stalker/ts/ShopApi$Reply;

.field public final synthetic f$4:Lru/stalker/ts/SocialViews$Plate;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ts/SocialPage;ILandroid/widget/LinearLayout;Lru/stalker/ts/ShopApi$Reply;Lru/stalker/ts/SocialViews$Plate;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda436;->f$0:Lru/stalker/ts/SocialPage;

    iput p2, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda436;->f$1:I

    iput-object p3, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda436;->f$2:Landroid/widget/LinearLayout;

    iput-object p4, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda436;->f$3:Lru/stalker/ts/ShopApi$Reply;

    iput-object p5, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda436;->f$4:Lru/stalker/ts/SocialViews$Plate;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda436;->f$0:Lru/stalker/ts/SocialPage;

    iget v1, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda436;->f$1:I

    iget-object v2, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda436;->f$2:Landroid/widget/LinearLayout;

    iget-object v3, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda436;->f$3:Lru/stalker/ts/ShopApi$Reply;

    iget-object v4, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda436;->f$4:Lru/stalker/ts/SocialViews$Plate;

    invoke-virtual {v0, v1, v2, v3, v4}, Lru/stalker/ts/SocialPage;->lambda$previewShare$195$ru-stalker-ts-SocialPage(ILandroid/widget/LinearLayout;Lru/stalker/ts/ShopApi$Reply;Lru/stalker/ts/SocialViews$Plate;)V

    return-void
.end method
