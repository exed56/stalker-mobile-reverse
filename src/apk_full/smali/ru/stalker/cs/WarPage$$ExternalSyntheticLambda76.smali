.class public final synthetic Lru/stalker/cs/WarPage$$ExternalSyntheticLambda76;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/cs/WarPage$Pick;


# instance fields
.field public final synthetic f$0:Lru/stalker/cs/WarPage;

.field public final synthetic f$1:Ljava/util/List;

.field public final synthetic f$2:Landroid/widget/ScrollView;

.field public final synthetic f$3:Lorg/json/JSONObject;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cs/WarPage;Ljava/util/List;Landroid/widget/ScrollView;Lorg/json/JSONObject;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cs/WarPage$$ExternalSyntheticLambda76;->f$0:Lru/stalker/cs/WarPage;

    iput-object p2, p0, Lru/stalker/cs/WarPage$$ExternalSyntheticLambda76;->f$1:Ljava/util/List;

    iput-object p3, p0, Lru/stalker/cs/WarPage$$ExternalSyntheticLambda76;->f$2:Landroid/widget/ScrollView;

    iput-object p4, p0, Lru/stalker/cs/WarPage$$ExternalSyntheticLambda76;->f$3:Lorg/json/JSONObject;

    return-void
.end method


# virtual methods
.method public final on(I)V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/cs/WarPage$$ExternalSyntheticLambda76;->f$0:Lru/stalker/cs/WarPage;

    iget-object v1, p0, Lru/stalker/cs/WarPage$$ExternalSyntheticLambda76;->f$1:Ljava/util/List;

    iget-object v2, p0, Lru/stalker/cs/WarPage$$ExternalSyntheticLambda76;->f$2:Landroid/widget/ScrollView;

    iget-object v3, p0, Lru/stalker/cs/WarPage$$ExternalSyntheticLambda76;->f$3:Lorg/json/JSONObject;

    invoke-virtual {v0, v1, v2, v3, p1}, Lru/stalker/cs/WarPage;->lambda$renderShop$83$ru-stalker-cs-WarPage(Ljava/util/List;Landroid/widget/ScrollView;Lorg/json/JSONObject;I)V

    return-void
.end method
