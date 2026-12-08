.class public final synthetic Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda449;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/function/IntConsumer;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/SocialPage;

.field public final synthetic f$1:[Landroid/widget/LinearLayout;

.field public final synthetic f$2:Lorg/json/JSONArray;

.field public final synthetic f$3:Lorg/json/JSONArray;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/SocialPage;[Landroid/widget/LinearLayout;Lorg/json/JSONArray;Lorg/json/JSONArray;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda449;->f$0:Lru/stalker/soc/SocialPage;

    iput-object p2, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda449;->f$1:[Landroid/widget/LinearLayout;

    iput-object p3, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda449;->f$2:Lorg/json/JSONArray;

    iput-object p4, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda449;->f$3:Lorg/json/JSONArray;

    return-void
.end method


# virtual methods
.method public final accept(I)V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda449;->f$0:Lru/stalker/soc/SocialPage;

    iget-object v1, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda449;->f$1:[Landroid/widget/LinearLayout;

    iget-object v2, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda449;->f$2:Lorg/json/JSONArray;

    iget-object v3, p0, Lru/stalker/soc/SocialPage$$ExternalSyntheticLambda449;->f$3:Lorg/json/JSONArray;

    invoke-virtual {v0, v1, v2, v3, p1}, Lru/stalker/soc/SocialPage;->lambda$renderGifts$338$ru-stalker-soc-SocialPage([Landroid/widget/LinearLayout;Lorg/json/JSONArray;Lorg/json/JSONArray;I)V

    return-void
.end method
