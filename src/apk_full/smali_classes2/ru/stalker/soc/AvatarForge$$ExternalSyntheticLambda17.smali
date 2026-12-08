.class public final synthetic Lru/stalker/soc/AvatarForge$$ExternalSyntheticLambda17;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/AvatarForge;

.field public final synthetic f$1:Landroid/content/Context;

.field public final synthetic f$2:Landroid/net/Uri;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/AvatarForge;Landroid/content/Context;Landroid/net/Uri;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/AvatarForge$$ExternalSyntheticLambda17;->f$0:Lru/stalker/soc/AvatarForge;

    iput-object p2, p0, Lru/stalker/soc/AvatarForge$$ExternalSyntheticLambda17;->f$1:Landroid/content/Context;

    iput-object p3, p0, Lru/stalker/soc/AvatarForge$$ExternalSyntheticLambda17;->f$2:Landroid/net/Uri;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/soc/AvatarForge$$ExternalSyntheticLambda17;->f$0:Lru/stalker/soc/AvatarForge;

    iget-object v1, p0, Lru/stalker/soc/AvatarForge$$ExternalSyntheticLambda17;->f$1:Landroid/content/Context;

    iget-object v2, p0, Lru/stalker/soc/AvatarForge$$ExternalSyntheticLambda17;->f$2:Landroid/net/Uri;

    invoke-virtual {v0, v1, v2}, Lru/stalker/soc/AvatarForge;->lambda$pickPhoto$9$ru-stalker-soc-AvatarForge(Landroid/content/Context;Landroid/net/Uri;)V

    return-void
.end method
