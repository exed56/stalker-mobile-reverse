.class public final synthetic Lru/stalker/ts/WarPage$$ExternalSyntheticLambda22;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/ts/WarPage$Callback;


# instance fields
.field public final synthetic f$0:Lru/stalker/ts/WarPage;

.field public final synthetic f$1:Ljava/lang/String;

.field public final synthetic f$2:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ts/WarPage;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ts/WarPage$$ExternalSyntheticLambda22;->f$0:Lru/stalker/ts/WarPage;

    iput-object p2, p0, Lru/stalker/ts/WarPage$$ExternalSyntheticLambda22;->f$1:Ljava/lang/String;

    iput-object p3, p0, Lru/stalker/ts/WarPage$$ExternalSyntheticLambda22;->f$2:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final done(Lru/stalker/ts/ShopApi$Reply;)V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/ts/WarPage$$ExternalSyntheticLambda22;->f$0:Lru/stalker/ts/WarPage;

    iget-object v1, p0, Lru/stalker/ts/WarPage$$ExternalSyntheticLambda22;->f$1:Ljava/lang/String;

    iget-object v2, p0, Lru/stalker/ts/WarPage$$ExternalSyntheticLambda22;->f$2:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, p1}, Lru/stalker/ts/WarPage;->lambda$request$58$ru-stalker-ts-WarPage(Ljava/lang/String;Ljava/lang/String;Lru/stalker/ts/ShopApi$Reply;)V

    return-void
.end method
