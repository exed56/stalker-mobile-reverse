.class public final synthetic Lru/stalker/anomaly/CsHome$$ExternalSyntheticLambda14;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/anomaly/CsHome$LangToggle$Listener;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/CsHome$Actions;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/CsHome$Actions;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/CsHome$$ExternalSyntheticLambda14;->f$0:Lru/stalker/anomaly/CsHome$Actions;

    return-void
.end method


# virtual methods
.method public final pick(Ljava/lang/String;)V
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/CsHome$$ExternalSyntheticLambda14;->f$0:Lru/stalker/anomaly/CsHome$Actions;

    invoke-interface {v0, p1}, Lru/stalker/anomaly/CsHome$Actions;->language(Ljava/lang/String;)V

    return-void
.end method
