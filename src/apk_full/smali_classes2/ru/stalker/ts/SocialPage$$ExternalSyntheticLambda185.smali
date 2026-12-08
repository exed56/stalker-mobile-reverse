.class public final synthetic Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda185;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/ts/SocialPage$Reply;


# instance fields
.field public final synthetic f$0:Lru/stalker/ts/SocialPage;

.field public final synthetic f$1:Lru/stalker/ts/SocialViews$Plate;

.field public final synthetic f$2:Landroid/widget/EditText;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ts/SocialPage;Lru/stalker/ts/SocialViews$Plate;Landroid/widget/EditText;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda185;->f$0:Lru/stalker/ts/SocialPage;

    iput-object p2, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda185;->f$1:Lru/stalker/ts/SocialViews$Plate;

    iput-object p3, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda185;->f$2:Landroid/widget/EditText;

    return-void
.end method


# virtual methods
.method public final done(Lru/stalker/ts/ShopApi$Reply;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda185;->f$0:Lru/stalker/ts/SocialPage;

    iget-object v1, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda185;->f$1:Lru/stalker/ts/SocialViews$Plate;

    iget-object v2, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda185;->f$2:Landroid/widget/EditText;

    invoke-virtual {v0, v1, v2, p1}, Lru/stalker/ts/SocialPage;->lambda$buildDmChat$39$ru-stalker-ts-SocialPage(Lru/stalker/ts/SocialViews$Plate;Landroid/widget/EditText;Lru/stalker/ts/ShopApi$Reply;)V

    return-void
.end method
