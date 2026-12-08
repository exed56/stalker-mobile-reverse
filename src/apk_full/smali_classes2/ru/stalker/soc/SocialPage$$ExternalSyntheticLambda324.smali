.class public final synthetic Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda324;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/SocialPage;

.field public final synthetic f$1:Landroid/widget/EditText;

.field public final synthetic f$2:Lru/stalker/soc/SocialViews$Plate;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/SocialPage;Landroid/widget/EditText;Lru/stalker/soc/SocialViews$Plate;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda324;->f$0:Lru/stalker/soc/SocialPage;

    iput-object p2, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda324;->f$1:Landroid/widget/EditText;

    iput-object p3, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda324;->f$2:Lru/stalker/soc/SocialViews$Plate;

    return-void
.end method


# virtual methods
.method public final onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 6

    .line 0
    iget-object v0, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda324;->f$0:Lru/stalker/soc/SocialPage;

    iget-object v1, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda324;->f$1:Landroid/widget/EditText;

    iget-object v2, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda324;->f$2:Lru/stalker/soc/SocialViews$Plate;

    move-object v3, p1

    move v4, p2

    move-object v5, p3

    invoke-virtual/range {v0 .. v5}, Lru/stalker/soc/SocialPage;->lambda$buildClanChat$405$ru-stalker-soc-SocialPage(Landroid/widget/EditText;Lru/stalker/soc/SocialViews$Plate;Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method
