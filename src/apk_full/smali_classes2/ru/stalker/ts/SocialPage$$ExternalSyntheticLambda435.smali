.class public final synthetic Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda435;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/ts/SocialPage;

.field public final synthetic f$1:J

.field public final synthetic f$2:Lru/stalker/ts/ShopApi$Reply;

.field public final synthetic f$3:Z


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ts/SocialPage;JLru/stalker/ts/ShopApi$Reply;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda435;->f$0:Lru/stalker/ts/SocialPage;

    iput-wide p2, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda435;->f$1:J

    iput-object p4, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda435;->f$2:Lru/stalker/ts/ShopApi$Reply;

    iput-boolean p5, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda435;->f$3:Z

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 5

    .line 0
    iget-object v0, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda435;->f$0:Lru/stalker/ts/SocialPage;

    iget-wide v1, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda435;->f$1:J

    iget-object v3, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda435;->f$2:Lru/stalker/ts/ShopApi$Reply;

    iget-boolean v4, p0, Lru/stalker/ts/SocialPage$$ExternalSyntheticLambda435;->f$3:Z

    invoke-virtual {v0, v1, v2, v3, v4}, Lru/stalker/ts/SocialPage;->lambda$loadMe$7$ru-stalker-ts-SocialPage(JLru/stalker/ts/ShopApi$Reply;Z)V

    return-void
.end method
