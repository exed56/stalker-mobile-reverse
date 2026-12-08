.class public final synthetic Lru/stalker/cs/AvatarForge$$ExternalSyntheticLambda20;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/cs/AvatarForge;

.field public final synthetic f$1:Lru/stalker/cs/ShopApi$Reply;

.field public final synthetic f$2:I


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cs/AvatarForge;Lru/stalker/cs/ShopApi$Reply;I)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cs/AvatarForge$$ExternalSyntheticLambda20;->f$0:Lru/stalker/cs/AvatarForge;

    iput-object p2, p0, Lru/stalker/cs/AvatarForge$$ExternalSyntheticLambda20;->f$1:Lru/stalker/cs/ShopApi$Reply;

    iput p3, p0, Lru/stalker/cs/AvatarForge$$ExternalSyntheticLambda20;->f$2:I

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/cs/AvatarForge$$ExternalSyntheticLambda20;->f$0:Lru/stalker/cs/AvatarForge;

    iget-object v1, p0, Lru/stalker/cs/AvatarForge$$ExternalSyntheticLambda20;->f$1:Lru/stalker/cs/ShopApi$Reply;

    iget v2, p0, Lru/stalker/cs/AvatarForge$$ExternalSyntheticLambda20;->f$2:I

    invoke-virtual {v0, v1, v2}, Lru/stalker/cs/AvatarForge;->lambda$use$18$ru-stalker-cs-AvatarForge(Lru/stalker/cs/ShopApi$Reply;I)V

    return-void
.end method
