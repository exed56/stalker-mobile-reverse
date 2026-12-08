.class public final synthetic Lru/stalker/ts/HelpCall$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/ts/HelpCall;

.field public final synthetic f$1:Lorg/json/JSONObject;

.field public final synthetic f$2:Lorg/json/JSONObject;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ts/HelpCall;Lorg/json/JSONObject;Lorg/json/JSONObject;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ts/HelpCall$$ExternalSyntheticLambda12;->f$0:Lru/stalker/ts/HelpCall;

    iput-object p2, p0, Lru/stalker/ts/HelpCall$$ExternalSyntheticLambda12;->f$1:Lorg/json/JSONObject;

    iput-object p3, p0, Lru/stalker/ts/HelpCall$$ExternalSyntheticLambda12;->f$2:Lorg/json/JSONObject;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/ts/HelpCall$$ExternalSyntheticLambda12;->f$0:Lru/stalker/ts/HelpCall;

    iget-object v1, p0, Lru/stalker/ts/HelpCall$$ExternalSyntheticLambda12;->f$1:Lorg/json/JSONObject;

    iget-object v2, p0, Lru/stalker/ts/HelpCall$$ExternalSyntheticLambda12;->f$2:Lorg/json/JSONObject;

    invoke-virtual {v0, v1, v2}, Lru/stalker/ts/HelpCall;->lambda$pollMine$1$ru-stalker-ts-HelpCall(Lorg/json/JSONObject;Lorg/json/JSONObject;)V

    return-void
.end method
