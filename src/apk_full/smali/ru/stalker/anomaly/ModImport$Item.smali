.class final Lru/stalker/anomaly/ModImport$Item;
.super Ljava/lang/Object;
.source "ModImport.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ModImport;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Item"
.end annotation


# instance fields
.field csize:J

.field dir:Z

.field flags:I

.field localHeader:J

.field method:I

.field name:Ljava/lang/String;

.field seven:Lru/stalker/anomaly/SevenZip$Entry;

.field size:J


# direct methods
.method constructor <init>()V
    .locals 0

    .line 61
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method
