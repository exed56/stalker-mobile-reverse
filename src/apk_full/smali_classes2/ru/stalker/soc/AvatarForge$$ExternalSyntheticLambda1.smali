.class public final synthetic Lru/stalker/soc/AvatarForge$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/Consumer;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/AvatarForge;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/AvatarForge;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/AvatarForge$$ExternalSyntheticLambda1;->f$0:Lru/stalker/soc/AvatarForge;

    return-void
.end method


# virtual methods
.method public final accept(Ljava/lang/Object;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/soc/AvatarForge$$ExternalSyntheticLambda1;->f$0:Lru/stalker/soc/AvatarForge;

    check-cast p1, Landroid/net/Uri;

    invoke-virtual {v0, p1}, Lru/stalker/soc/AvatarForge;->lambda$pickPhoto$10$ru-stalker-soc-AvatarForge(Landroid/net/Uri;)V

    return-void
.end method
