.class public final synthetic Lru/stalker/soc/ZoneBackdrop$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/ZoneBackdrop;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/ZoneBackdrop;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/ZoneBackdrop$$ExternalSyntheticLambda1;->f$0:Lru/stalker/soc/ZoneBackdrop;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/soc/ZoneBackdrop$$ExternalSyntheticLambda1;->f$0:Lru/stalker/soc/ZoneBackdrop;

    invoke-virtual {v0}, Landroid/view/View;->invalidate()V

    return-void
.end method
