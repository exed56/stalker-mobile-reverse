.class final Lru/stalker/anomaly/ModCheck$Overlap;
.super Ljava/lang/Object;
.source "ModCheck.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ModCheck;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Overlap"
.end annotation


# instance fields
.field configs:I

.field files:I

.field loser:Lru/stalker/anomaly/ModLibrary$Mod;

.field final sample:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field scripts:I

.field winner:Lru/stalker/anomaly/ModLibrary$Mod;


# direct methods
.method constructor <init>()V
    .locals 1

    .line 353
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 356
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/ModCheck$Overlap;->sample:Ljava/util/List;

    return-void
.end method
