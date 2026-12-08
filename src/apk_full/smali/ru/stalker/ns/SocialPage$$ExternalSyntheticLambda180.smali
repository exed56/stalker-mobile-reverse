.class public final synthetic Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda180;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/ns/SocialPage$Reply;


# instance fields
.field public final synthetic f$0:Lru/stalker/ns/SocialPage;

.field public final synthetic f$1:I

.field public final synthetic f$2:Lorg/json/JSONObject;

.field public final synthetic f$3:Ljava/lang/String;

.field public final synthetic f$4:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ns/SocialPage;ILorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda180;->f$0:Lru/stalker/ns/SocialPage;

    iput p2, p0, Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda180;->f$1:I

    iput-object p3, p0, Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda180;->f$2:Lorg/json/JSONObject;

    iput-object p4, p0, Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda180;->f$3:Ljava/lang/String;

    iput-object p5, p0, Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda180;->f$4:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final done(Lru/stalker/ns/ShopApi$Reply;)V
    .locals 6

    .line 0
    iget-object v0, p0, Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda180;->f$0:Lru/stalker/ns/SocialPage;

    iget v1, p0, Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda180;->f$1:I

    iget-object v2, p0, Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda180;->f$2:Lorg/json/JSONObject;

    iget-object v3, p0, Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda180;->f$3:Ljava/lang/String;

    iget-object v4, p0, Lru/stalker/ns/SocialPage$$ExternalSyntheticLambda180;->f$4:Ljava/lang/String;

    move-object v5, p1

    invoke-virtual/range {v0 .. v5}, Lru/stalker/ns/SocialPage;->lambda$loadTop$288$ru-stalker-ns-SocialPage(ILorg/json/JSONObject;Ljava/lang/String;Ljava/lang/String;Lru/stalker/ns/ShopApi$Reply;)V

    return-void
.end method
