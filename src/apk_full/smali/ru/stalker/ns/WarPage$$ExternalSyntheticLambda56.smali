.class public final synthetic Lru/stalker/ns/WarPage$$ExternalSyntheticLambda56;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/ns/WarPage$Callback;


# instance fields
.field public final synthetic f$0:Lru/stalker/ns/WarPage;

.field public final synthetic f$1:Landroid/widget/LinearLayout;

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ns/WarPage;Landroid/widget/LinearLayout;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ns/WarPage$$ExternalSyntheticLambda56;->f$0:Lru/stalker/ns/WarPage;

    iput-object p2, p0, Lru/stalker/ns/WarPage$$ExternalSyntheticLambda56;->f$1:Landroid/widget/LinearLayout;

    iput-object p3, p0, Lru/stalker/ns/WarPage$$ExternalSyntheticLambda56;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final done(Lru/stalker/ns/ShopApi$Reply;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/ns/WarPage$$ExternalSyntheticLambda56;->f$0:Lru/stalker/ns/WarPage;

    iget-object v1, p0, Lru/stalker/ns/WarPage$$ExternalSyntheticLambda56;->f$1:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lru/stalker/ns/WarPage$$ExternalSyntheticLambda56;->f$2:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, p1}, Lru/stalker/ns/WarPage;->lambda$loadBoard$76$ru-stalker-ns-WarPage(Landroid/widget/LinearLayout;Ljava/lang/String;Lru/stalker/ns/ShopApi$Reply;)V

    return-void
.end method
