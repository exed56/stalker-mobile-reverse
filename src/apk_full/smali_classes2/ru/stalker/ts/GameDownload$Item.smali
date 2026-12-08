.class final Lru/stalker/ts/GameDownload$Item;
.super Ljava/lang/Object;
.source "GameDownload.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/ts/GameDownload;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Item"
.end annotation


# instance fields
.field name:Ljava/lang/String;

.field path:Ljava/lang/String;

.field size:J

.field url:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .locals 2

    .line 85
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const-wide/16 v0, -0x1

    .line 87
    iput-wide v0, p0, Lru/stalker/ts/GameDownload$Item;->size:J

    return-void
.end method

.method synthetic constructor <init>(Lru/stalker/ts/GameDownload-IA;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/ts/GameDownload$Item;-><init>()V

    return-void
.end method
