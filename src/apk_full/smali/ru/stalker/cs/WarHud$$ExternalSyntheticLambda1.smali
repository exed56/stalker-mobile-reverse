.class public final synthetic Lru/stalker/cs/WarHud$$ExternalSyntheticLambda1;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field public final synthetic f$0:Lru/stalker/cs/WarHud;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cs/WarHud;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cs/WarHud$$ExternalSyntheticLambda1;->f$0:Lru/stalker/cs/WarHud;

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/cs/WarHud$$ExternalSyntheticLambda1;->f$0:Lru/stalker/cs/WarHud;

    check-cast p1, Lru/stalker/cs/WarHud$Row;

    check-cast p2, Lru/stalker/cs/WarHud$Row;

    invoke-virtual {v0, p1, p2}, Lru/stalker/cs/WarHud;->lambda$drawBoard$0$ru-stalker-cs-WarHud(Lru/stalker/cs/WarHud$Row;Lru/stalker/cs/WarHud$Row;)I

    move-result p1

    return p1
.end method
