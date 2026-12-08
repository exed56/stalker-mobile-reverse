.class final Lru/stalker/anomaly/ModCheck$BuildReport;
.super Ljava/lang/Object;
.source "ModCheck.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ModCheck;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "BuildReport"
.end annotation


# instance fields
.field errors:I

.field final findings:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lru/stalker/anomaly/ModCheck$Finding;",
            ">;"
        }
    .end annotation
.end field

.field final overlaps:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lru/stalker/anomaly/ModCheck$Overlap;",
            ">;"
        }
    .end annotation
.end field

.field final perMod:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/util/List<",
            "Lru/stalker/anomaly/ModCheck$Finding;",
            ">;>;"
        }
    .end annotation
.end field

.field warnings:I


# direct methods
.method constructor <init>()V
    .locals 1

    .line 359
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 361
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/ModCheck$BuildReport;->findings:Ljava/util/List;

    .line 362
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/ModCheck$BuildReport;->overlaps:Ljava/util/List;

    .line 363
    new-instance v0, Ljava/util/HashMap;

    invoke-direct {v0}, Ljava/util/HashMap;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/ModCheck$BuildReport;->perMod:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method add(Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 366
    new-instance v0, Lru/stalker/anomaly/ModCheck$Finding;

    invoke-direct {v0, p2, p3, p4}, Lru/stalker/anomaly/ModCheck$Finding;-><init>(ILjava/lang/String;Ljava/lang/String;)V

    if-nez p1, :cond_0

    .line 367
    iget-object p1, p0, Lru/stalker/anomaly/ModCheck$BuildReport;->findings:Ljava/util/List;

    invoke-interface {p1, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    goto :goto_0

    .line 369
    :cond_0
    iget-object p3, p0, Lru/stalker/anomaly/ModCheck$BuildReport;->perMod:Ljava/util/Map;

    invoke-interface {p3, p1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object p3

    check-cast p3, Ljava/util/List;

    if-nez p3, :cond_1

    .line 370
    iget-object p3, p0, Lru/stalker/anomaly/ModCheck$BuildReport;->perMod:Ljava/util/Map;

    new-instance p4, Ljava/util/ArrayList;

    invoke-direct {p4}, Ljava/util/ArrayList;-><init>()V

    invoke-interface {p3, p1, p4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    move-object p3, p4

    .line 371
    :cond_1
    invoke-interface {p3, v0}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    :goto_0
    const/4 p1, 0x3

    if-ne p2, p1, :cond_2

    .line 373
    iget p1, p0, Lru/stalker/anomaly/ModCheck$BuildReport;->errors:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lru/stalker/anomaly/ModCheck$BuildReport;->errors:I

    :cond_2
    const/4 p1, 0x2

    if-ne p2, p1, :cond_3

    .line 374
    iget p1, p0, Lru/stalker/anomaly/ModCheck$BuildReport;->warnings:I

    add-int/lit8 p1, p1, 0x1

    iput p1, p0, Lru/stalker/anomaly/ModCheck$BuildReport;->warnings:I

    :cond_3
    return-void
.end method
