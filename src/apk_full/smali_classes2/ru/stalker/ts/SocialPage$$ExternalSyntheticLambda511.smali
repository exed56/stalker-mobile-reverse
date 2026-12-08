.class public final synthetic Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda511;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/ts/SocialPage$Reply;


# instance fields
.field public final synthetic f$0:Lru/stalker/ts/SocialPage;

.field public final synthetic f$1:Landroid/widget/LinearLayout;

.field public final synthetic f$2:Z


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ts/SocialPage;Landroid/widget/LinearLayout;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda511;->f$0:Lru/stalker/ts/SocialPage;

    iput-object p2, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda511;->f$1:Landroid/widget/LinearLayout;

    iput-boolean p3, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda511;->f$2:Z

    return-void
.end method


# virtual methods
.method public final done(Lru/stalker/ts/ShopApi$Reply;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda511;->f$0:Lru/stalker/ts/SocialPage;

    iget-object v1, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda511;->f$1:Landroid/widget/LinearLayout;

    iget-boolean v2, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda511;->f$2:Z

    invoke-virtual {v0, v1, v2, p1}, Lru/stalker/ts/SocialPage;->lambda$buildMpTop$275$ru-stalker-ts-SocialPage(Landroid/widget/LinearLayout;ZLru/stalker/ts/ShopApi$Reply;)V

    return-void
.end method
