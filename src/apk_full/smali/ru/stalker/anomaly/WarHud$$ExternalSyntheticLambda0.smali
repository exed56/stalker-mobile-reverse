.class public final synthetic Lru/stalker/anomaly/WarHud$$ExternalSyntheticLambda0;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/util/Comparator;


# instance fields
.field public final synthetic f$0:Lru/stalker/anomaly/WarHud;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/anomaly/WarHud;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/anomaly/WarHud$$ExternalSyntheticLambda0;->f$0:Lru/stalker/anomaly/WarHud;

    return-void
.end method


# virtual methods
.method public final compare(Ljava/lang/Object;Ljava/lang/Object;)I
    .locals 1

    .line 0
    iget-object v0, p0, Lru/stalker/anomaly/WarHud$$ExternalSyntheticLambda0;->f$0:Lru/stalker/anomaly/WarHud;

    check-cast p1, Lru/stalker/anomaly/WarHud$Row;

    check-cast p2, Lru/stalker/anomaly/WarHud$Row;

    invoke-virtual {v0, p1, p2}, Lru/stalker/anomaly/WarHud;->lambda$drawBoard$0$ru-stalker-anomaly-WarHud(Lru/stalker/anomaly/WarHud$Row;Lru/stalker/anomaly/WarHud$Row;)I

    move-result p1

    return p1
.end method
