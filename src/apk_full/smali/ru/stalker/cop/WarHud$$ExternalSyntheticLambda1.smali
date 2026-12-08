.class public final synthetic Lru/stalker/cop/WarHud$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/WarHud;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/WarHud;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/WarHud$$ExternalSyntheticLambda1;->f$0:Lru/stalker/cop/WarHud;

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/cop/WarHud$$ExternalSyntheticLambda1;->f$0:Lru/stalker/cop/WarHud;

    check-cast p1, Lru/stalker/cop/WarHud$Row;

    check-cast p2, Lru/stalker/cop/WarHud$Row;

    invoke-virtual {v0, p1, p2}, Lru/stalker/cop/WarHud;->lambda$drawBoard$0$ru-stalker-cop-WarHud(Lru/stalker/cop/WarHud$Row;Lru/stalker/cop/WarHud$Row;)I

    move-result p1

    return p1
.end method
