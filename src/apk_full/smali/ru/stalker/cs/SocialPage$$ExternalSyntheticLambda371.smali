.class public final synthetic Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda371;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/cs/SocialPage;

.field public final synthetic f$1:Landroid/widget/EditText;

.field public final synthetic f$2:Lru/stalker/cs/SocialViews$Plate;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cs/SocialPage;Landroid/widget/EditText;Lru/stalker/cs/SocialViews$Plate;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda371;->f$0:Lru/stalker/cs/SocialPage;

    iput-object p2, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda371;->f$1:Landroid/widget/EditText;

    iput-object p3, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda371;->f$2:Lru/stalker/cs/SocialViews$Plate;

    return-void
.end method


# virtual methods
.method public final onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 6

    .line 0
    iget-object v0, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda371;->f$0:Lru/stalker/cs/SocialPage;

    iget-object v1, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda371;->f$1:Landroid/widget/EditText;

    iget-object v2, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda371;->f$2:Lru/stalker/cs/SocialViews$Plate;

    move-object v3, p1

    move v4, p2

    move-object v5, p3

    invoke-virtual/range {v0 .. v5}, Lru/stalker/cs/SocialPage;->lambda$buildClanChat$406$ru-stalker-cs-SocialPage(Landroid/widget/EditText;Lru/stalker/cs/SocialViews$Plate;Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method
