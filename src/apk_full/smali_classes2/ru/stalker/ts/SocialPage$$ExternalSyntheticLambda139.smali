.class public final synthetic Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda139;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Landroid/widget/TextView$OnEditorActionListener;


# instance fields
.field public final synthetic f$0:Lru/stalker/ts/SocialPage;

.field public final synthetic f$1:Landroid/widget/EditText;

.field public final synthetic f$2:Lru/stalker/ts/SocialViews$Plate;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ts/SocialPage;Landroid/widget/EditText;Lru/stalker/ts/SocialViews$Plate;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda139;->f$0:Lru/stalker/ts/SocialPage;

    iput-object p2, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda139;->f$1:Landroid/widget/EditText;

    iput-object p3, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda139;->f$2:Lru/stalker/ts/SocialViews$Plate;

    return-void
.end method


# virtual methods
.method public final onEditorAction(Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z
    .locals 6

    .line 0
    iget-object v0, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda139;->f$0:Lru/stalker/ts/SocialPage;

    iget-object v1, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda139;->f$1:Landroid/widget/EditText;

    iget-object v2, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda139;->f$2:Lru/stalker/ts/SocialViews$Plate;

    move-object v3, p1

    move v4, p2

    move-object v5, p3

    invoke-virtual/range {v0 .. v5}, Lru/stalker/ts/SocialPage;->lambda$buildClanChat$406$ru-stalker-ts-SocialPage(Landroid/widget/EditText;Lru/stalker/ts/SocialViews$Plate;Landroid/widget/TextView;ILandroid/view/KeyEvent;)Z

    move-result p1

    return p1
.end method
