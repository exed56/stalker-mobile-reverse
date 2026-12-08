.class final Lru/stalker/anomaly/ModApi$Stat;
.super Ljava/lang/Object;
.source "ModApi.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ModApi;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Stat"
.end annotation


# instance fields
.field final dist:[I

.field downloads:I

.field installed:Z

.field mine:I

.field rating:D

.field votes:I


# direct methods
.method constructor <init>()V
    .locals 1

    .line 22
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x5

    .line 25
    new-array v0, v0, [I

    iput-object v0, p0, Lru/stalker/anomaly/ModApi$Stat;->dist:[I

    return-void
.end method
