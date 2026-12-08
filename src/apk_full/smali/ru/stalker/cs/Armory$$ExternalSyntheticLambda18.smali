.class public final synthetic Lru/stalker/cs/Armory$$ExternalSyntheticLambda18;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/cs/Armory;

.field public final synthetic f$1:Landroid/view/View;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cs/Armory;Landroid/view/View;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cs/Armory$$ExternalSyntheticLambda18;->f$0:Lru/stalker/cs/Armory;

    iput-object p2, p0, Lru/stalker/cs/Armory$$ExternalSyntheticLambda18;->f$1:Landroid/view/View;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 2

    .line 0
    iget-object v0, p0, Lru/stalker/cs/Armory$$ExternalSyntheticLambda18;->f$0:Lru/stalker/cs/Armory;

    iget-object v1, p0, Lru/stalker/cs/Armory$$ExternalSyntheticLambda18;->f$1:Landroid/view/View;

    invoke-virtual {v0, v1}, Lru/stalker/cs/Armory;->lambda$select$11$ru-stalker-cs-Armory(Landroid/view/View;)V

    return-void
.end method
