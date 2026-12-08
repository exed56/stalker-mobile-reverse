.class public final synthetic Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda83;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/view/View$OnClickListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/SocialPage;

.field public final synthetic f$1:Z

.field public final synthetic f$2:Landroid/widget/EditText;

.field public final synthetic f$3:Landroid/widget/EditText;

.field public final synthetic f$4:Landroid/widget/EditText;

.field public final synthetic f$5:Lru/stalker/soc/SocialViews$Plate;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/SocialPage;ZLandroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Lru/stalker/soc/SocialViews$Plate;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda83;->f$0:Lru/stalker/soc/SocialPage;

    iput-boolean p2, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda83;->f$1:Z

    iput-object p3, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda83;->f$2:Landroid/widget/EditText;

    iput-object p4, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda83;->f$3:Landroid/widget/EditText;

    iput-object p5, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda83;->f$4:Landroid/widget/EditText;

    iput-object p6, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda83;->f$5:Lru/stalker/soc/SocialViews$Plate;

    return-void
.end method


# virtual methods
.method public final onClick(Landroid/view/View;)V
    .locals 7

    .line 0
    iget-object v0, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda83;->f$0:Lru/stalker/soc/SocialPage;

    iget-boolean v1, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda83;->f$1:Z

    iget-object v2, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda83;->f$2:Landroid/widget/EditText;

    iget-object v3, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda83;->f$3:Landroid/widget/EditText;

    iget-object v4, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda83;->f$4:Landroid/widget/EditText;

    iget-object v5, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda83;->f$5:Lru/stalker/soc/SocialViews$Plate;

    move-object v6, p1

    invoke-virtual/range {v0 .. v6}, Lru/stalker/soc/SocialPage;->lambda$buildClanEditor$461$ru-stalker-soc-SocialPage(ZLandroid/widget/EditText;Landroid/widget/EditText;Landroid/widget/EditText;Lru/stalker/soc/SocialViews$Plate;Landroid/view/View;)V

    return-void
.end method
