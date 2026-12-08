.class public final synthetic Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda185;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/cs/SocialPage;

.field public final synthetic f$1:Landroid/widget/EditText;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cs/SocialPage;Landroid/widget/EditText;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda185;->f$0:Lru/stalker/cs/SocialPage;

    iput-object p2, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda185;->f$1:Landroid/widget/EditText;

    return-void
.end method


# virtual methods
.method public final onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda185;->f$0:Lru/stalker/cs/SocialPage;

    iget-object v1, p0, Lru/stalker/cs/SocialPage$$ExternalSyntheticLambda185;->f$1:Landroid/widget/EditText;

    invoke-virtual {v0, v1, p1, p2, p3}, Lru/stalker/cs/SocialPage;->lambda$renderClanList$384$ru-stalker-cs-SocialPage(Landroid/widget/EditText;Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method
