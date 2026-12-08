.class public final synthetic Lru/stalker/anomaly/CoopLog$$ExternalSyntheticLambda3;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lorg/json/JSONObject;

.field public final synthetic f$1:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>(Lorg/json/JSONObject;Ljava/io/File;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/CoopLog$$ExternalSyntheticLambda3;->f$0:Lorg/json/JSONObject;

    iput-object p2, p0, Lru/stalker/anomaly/CoopLog$$ExternalSyntheticLambda3;->f$1:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/CoopLog$$ExternalSyntheticLambda3;->f$0:Lorg/json/JSONObject;

    iget-object v1, p0, Lru/stalker/anomaly/CoopLog$$ExternalSyntheticLambda3;->f$1:Ljava/io/File;

    invoke-static {v0, v1}, Lru/stalker/anomaly/CoopLog;->lambda$finish$1(Lorg/json/JSONObject;Ljava/io/File;)V

    return-void
.end method
