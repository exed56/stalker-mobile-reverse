.class public final synthetic Lru/stalker/ts/TouchControls$$ExternalSyntheticLambda21;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/ts/TouchControls;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ts/TouchControls;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ts/TouchControls$$ExternalSyntheticLambda21;->f$0:Lru/stalker/ts/TouchControls;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/ts/TouchControls$$ExternalSyntheticLambda21;->f$0:Lru/stalker/ts/TouchControls;

    invoke-virtual {v0}, Lru/stalker/ts/TouchControls;->lambda$trackpadTouch$17$ru-stalker-ts-TouchControls()V

    return-void
.end method
