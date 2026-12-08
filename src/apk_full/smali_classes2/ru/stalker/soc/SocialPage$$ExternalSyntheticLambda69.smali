.class public final synthetic Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda69;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/SocialPage;

.field public final synthetic f$1:Landroid/net/Uri;

.field public final synthetic f$2:[[B

.field public final synthetic f$3:Landroid/widget/ImageView;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/SocialPage;Landroid/net/Uri;[[BLandroid/widget/ImageView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda69;->f$0:Lru/stalker/soc/SocialPage;

    iput-object p2, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda69;->f$1:Landroid/net/Uri;

    iput-object p3, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda69;->f$2:[[B

    iput-object p4, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda69;->f$3:Landroid/widget/ImageView;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda69;->f$0:Lru/stalker/soc/SocialPage;

    iget-object v1, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda69;->f$1:Landroid/net/Uri;

    iget-object v2, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda69;->f$2:[[B

    iget-object v3, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda69;->f$3:Landroid/widget/ImageView;

    invoke-virtual {v0, v1, v2, v3}, Lru/stalker/soc/SocialPage;->lambda$photoUpload$114$ru-stalker-soc-SocialPage(Landroid/net/Uri;[[BLandroid/widget/ImageView;)V

    return-void
.end method
