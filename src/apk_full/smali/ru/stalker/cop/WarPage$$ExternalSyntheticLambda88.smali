.class public final synthetic Lru/stalker/cop/WarPage$$ExternalSyntheticLambda88;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/cop/WarPage$Callback;


# instance fields
.field public final synthetic f$0:[Lorg/json/JSONObject;

.field public final synthetic f$1:[Ljava/lang/String;

.field public final synthetic f$2:Ljava/lang/Runnable;


# direct methods
.method public synthetic constructor <init>([Lorg/json/JSONObject;[Ljava/lang/String;Ljava/lang/Runnable;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda88;->f$0:[Lorg/json/JSONObject;

    iput-object p2, p0, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda88;->f$1:[Ljava/lang/String;

    iput-object p3, p0, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda88;->f$2:Ljava/lang/Runnable;

    return-void
.end method


# virtual methods
.method public final done(Lru/stalker/cop/ShopApi$Reply;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda88;->f$0:[Lorg/json/JSONObject;

    iget-object v1, p0, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda88;->f$1:[Ljava/lang/String;

    iget-object v2, p0, Lru/stalker/cop/WarPage$$ExternalSyntheticLambda88;->f$2:Ljava/lang/Runnable;

    invoke-static {v0, v1, v2, p1}, Lru/stalker/cop/WarPage;->lambda$open$1([Lorg/json/JSONObject;[Ljava/lang/String;Ljava/lang/Runnable;Lru/stalker/cop/ShopApi$Reply;)V

    return-void
.end method
