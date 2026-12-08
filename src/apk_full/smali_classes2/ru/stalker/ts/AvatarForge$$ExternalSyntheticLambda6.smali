.class public final synthetic Lru/stalker/ts/AvatarForge$$ExternalSyntheticLambda6;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/ts/AvatarForge;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Landroid/graphics/Bitmap;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ts/AvatarForge;Ljava/lang/String;Landroid/graphics/Bitmap;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ts/AvatarForge$$ExternalSyntheticLambda6;->f$0:Lru/stalker/ts/AvatarForge;

    iput-object p2, p0, Lru/stalker/ts/AvatarForge$$ExternalSyntheticLambda6;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lru/stalker/ts/AvatarForge$$ExternalSyntheticLambda6;->f$2:Landroid/graphics/Bitmap;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/ts/AvatarForge$$ExternalSyntheticLambda6;->f$0:Lru/stalker/ts/AvatarForge;

    iget-object v1, p0, Lru/stalker/ts/AvatarForge$$ExternalSyntheticLambda6;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lru/stalker/ts/AvatarForge$$ExternalSyntheticLambda6;->f$2:Landroid/graphics/Bitmap;

    invoke-virtual {v0, v1, v2}, Lru/stalker/ts/AvatarForge;->lambda$pickPhoto$8$ru-stalker-ts-AvatarForge(Ljava/lang/String;Landroid/graphics/Bitmap;)V

    return-void
.end method
