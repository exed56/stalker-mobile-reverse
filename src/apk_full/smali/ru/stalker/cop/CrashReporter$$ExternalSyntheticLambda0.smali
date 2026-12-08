.class public final synthetic Lru/stalker/cop/CrashReporter$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lorg/json/JSONObject;

.field public final synthetic f$1:Landroid/content/Context;

.field public final synthetic f$2:Lru/stalker/cop/CrashReporter$Result;


# direct methods
.method public synthetic constructor <init>(Lorg/json/JSONObject;Landroid/content/Context;Lru/stalker/cop/CrashReporter$Result;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/CrashReporter$$ExternalSyntheticLambda0;->f$0:Lorg/json/JSONObject;

    iput-object p2, p0, Lru/stalker/cop/CrashReporter$$ExternalSyntheticLambda0;->f$1:Landroid/content/Context;

    iput-object p3, p0, Lru/stalker/cop/CrashReporter$$ExternalSyntheticLambda0;->f$2:Lru/stalker/cop/CrashReporter$Result;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/cop/CrashReporter$$ExternalSyntheticLambda0;->f$0:Lorg/json/JSONObject;

    iget-object v1, p0, Lru/stalker/cop/CrashReporter$$ExternalSyntheticLambda0;->f$1:Landroid/content/Context;

    iget-object v2, p0, Lru/stalker/cop/CrashReporter$$ExternalSyntheticLambda0;->f$2:Lru/stalker/cop/CrashReporter$Result;

    invoke-static {v0, v1, v2}, Lru/stalker/cop/CrashReporter;->lambda$send$0(Lorg/json/JSONObject;Landroid/content/Context;Lru/stalker/cop/CrashReporter$Result;)V

    return-void
.end method
