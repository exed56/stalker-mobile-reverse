.class public final synthetic Lru/stalker/cop/HelpCall$$ExternalSyntheticLambda12;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/HelpCall;

.field public final synthetic f$1:I

.field public final synthetic f$2:Lorg/json/JSONArray;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/HelpCall;ILorg/json/JSONArray;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/HelpCall$$ExternalSyntheticLambda12;->f$0:Lru/stalker/cop/HelpCall;

    iput p2, p0, Lru/stalker/cop/HelpCall$$ExternalSyntheticLambda12;->f$1:I

    iput-object p3, p0, Lru/stalker/cop/HelpCall$$ExternalSyntheticLambda12;->f$2:Lorg/json/JSONArray;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/cop/HelpCall$$ExternalSyntheticLambda12;->f$0:Lru/stalker/cop/HelpCall;

    iget v1, p0, Lru/stalker/cop/HelpCall$$ExternalSyntheticLambda12;->f$1:I

    iget-object v2, p0, Lru/stalker/cop/HelpCall$$ExternalSyntheticLambda12;->f$2:Lorg/json/JSONArray;

    invoke-virtual {v0, v1, v2}, Lru/stalker/cop/HelpCall;->lambda$pollCalls$3$ru-stalker-cop-HelpCall(ILorg/json/JSONArray;)V

    return-void
.end method
