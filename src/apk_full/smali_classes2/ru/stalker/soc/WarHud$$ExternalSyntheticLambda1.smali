.class public final synthetic Lru/stalker/soc/WarHud$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/WarHud;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/WarHud;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/WarHud$$ExternalSyntheticLambda1;->f$0:Lru/stalker/soc/WarHud;

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/soc/WarHud$$ExternalSyntheticLambda1;->f$0:Lru/stalker/soc/WarHud;

    check-cast p1, Lru/stalker/soc/WarHud$Row;

    check-cast p2, Lru/stalker/soc/WarHud$Row;

    invoke-virtual {v0, p1, p2}, Lru/stalker/soc/WarHud;->lambda$drawBoard$0$ru-stalker-soc-WarHud(Lru/stalker/soc/WarHud$Row;Lru/stalker/soc/WarHud$Row;)I

    move-result p1

    return p1
.end method
