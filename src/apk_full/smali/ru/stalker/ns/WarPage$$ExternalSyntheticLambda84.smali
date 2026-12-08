.class public final synthetic Lru/stalker/ns/WarPage$$ExternalSyntheticLambda84;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/ns/WarPage$Callback;


# instance fields
.field public final synthetic f$0:Lru/stalker/ns/WarPage;

.field public final synthetic f$1:Landroid/widget/TextView;

.field public final synthetic f$2:Landroid/app/Dialog;

.field public final synthetic f$3:Z


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ns/WarPage;Landroid/widget/TextView;Landroid/app/Dialog;Z)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ns/WarPage$$ExternalSyntheticLambda84;->f$0:Lru/stalker/ns/WarPage;

    iput-object p2, p0, Lru/stalker/ns/WarPage$$ExternalSyntheticLambda84;->f$1:Landroid/widget/TextView;

    iput-object p3, p0, Lru/stalker/ns/WarPage$$ExternalSyntheticLambda84;->f$2:Landroid/app/Dialog;

    iput-boolean p4, p0, Lru/stalker/ns/WarPage$$ExternalSyntheticLambda84;->f$3:Z

    return-void
.end method


# virtual methods
.method public final done(Lru/stalker/ns/ShopApi$Reply;)V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/ns/WarPage$$ExternalSyntheticLambda84;->f$0:Lru/stalker/ns/WarPage;

    iget-object v1, p0, Lru/stalker/ns/WarPage$$ExternalSyntheticLambda84;->f$1:Landroid/widget/TextView;

    iget-object v2, p0, Lru/stalker/ns/WarPage$$ExternalSyntheticLambda84;->f$2:Landroid/app/Dialog;

    iget-boolean v3, p0, Lru/stalker/ns/WarPage$$ExternalSyntheticLambda84;->f$3:Z

    invoke-virtual {v0, v1, v2, v3, p1}, Lru/stalker/ns/WarPage;->lambda$challenge$49$ru-stalker-ns-WarPage(Landroid/widget/TextView;Landroid/app/Dialog;ZLru/stalker/ns/ShopApi$Reply;)V

    return-void
.end method
