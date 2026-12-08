.class public final synthetic Lru/stalker/ns/HelpCall$$ExternalSyntheticLambda10;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/ns/HelpCall;

.field public final synthetic f$1:I

.field public final synthetic f$2:Lorg/json/JSONArray;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ns/HelpCall;ILorg/json/JSONArray;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ns/HelpCall$$ExternalSyntheticLambda10;->f$0:Lru/stalker/ns/HelpCall;

    iput p2, p0, Lru/stalker/ns/HelpCall$$ExternalSyntheticLambda10;->f$1:I

    iput-object p3, p0, Lru/stalker/ns/HelpCall$$ExternalSyntheticLambda10;->f$2:Lorg/json/JSONArray;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/ns/HelpCall$$ExternalSyntheticLambda10;->f$0:Lru/stalker/ns/HelpCall;

    iget v1, p0, Lru/stalker/ns/HelpCall$$ExternalSyntheticLambda10;->f$1:I

    iget-object v2, p0, Lru/stalker/ns/HelpCall$$ExternalSyntheticLambda10;->f$2:Lorg/json/JSONArray;

    invoke-virtual {v0, v1, v2}, Lru/stalker/ns/HelpCall;->lambda$pollCalls$3$ru-stalker-ns-HelpCall(ILorg/json/JSONArray;)V

    return-void
.end method
