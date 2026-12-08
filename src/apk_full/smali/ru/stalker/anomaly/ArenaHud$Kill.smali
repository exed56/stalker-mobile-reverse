.class final Lru/stalker/anomaly/ArenaHud$Kill;
.super Ljava/lang/Object;
.source "ArenaHud.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ArenaHud;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Kill"
.end annotation


# instance fields
.field at:J

.field flags:I

.field hs:Z

.field killer:Ljava/lang/String;

.field kt:I

.field mine:Z

.field streak:I

.field victim:Ljava/lang/String;

.field vt:I

.field weapon:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 81
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lru/stalker/anomaly/ArenaHud-IA;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/ArenaHud$Kill;-><init>()V

    return-void
.end method
