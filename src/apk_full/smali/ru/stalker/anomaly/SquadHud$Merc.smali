.class final Lru/stalker/anomaly/SquadHud$Merc;
.super Ljava/lang/Object;
.source "SquadHud.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/SquadHud;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Merc"
.end annotation


# instance fields
.field bearing:I

.field bearingShown:F

.field bornAt:J

.field dead:Z

.field deadAt:J

.field dist:I

.field flags:I

.field ghost:F

.field ghostHold:J

.field healAt:J

.field hitAt:J

.field hp:F

.field id:I

.field name:Ljava/lang/String;

.field player:Z

.field portrait:I

.field shown:F

.field type:I

.field weapon:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .locals 2

    .line 60
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x1

    .line 61
    iput v0, p0, Lru/stalker/anomaly/SquadHud$Merc;->type:I

    const/4 v0, -0x1

    iput v0, p0, Lru/stalker/anomaly/SquadHud$Merc;->dist:I

    .line 62
    const-string v1, ""

    iput-object v1, p0, Lru/stalker/anomaly/SquadHud$Merc;->name:Ljava/lang/String;

    iput-object v1, p0, Lru/stalker/anomaly/SquadHud$Merc;->weapon:Ljava/lang/String;

    .line 64
    iput v0, p0, Lru/stalker/anomaly/SquadHud$Merc;->portrait:I

    const/high16 v0, 0x3f800000    # 1.0f

    .line 65
    iput v0, p0, Lru/stalker/anomaly/SquadHud$Merc;->hp:F

    iput v0, p0, Lru/stalker/anomaly/SquadHud$Merc;->shown:F

    iput v0, p0, Lru/stalker/anomaly/SquadHud$Merc;->ghost:F

    const-wide/16 v0, -0x2710

    .line 66
    iput-wide v0, p0, Lru/stalker/anomaly/SquadHud$Merc;->hitAt:J

    iput-wide v0, p0, Lru/stalker/anomaly/SquadHud$Merc;->healAt:J

    return-void
.end method

.method synthetic constructor <init>(Lru/stalker/anomaly/SquadHud-IA;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/SquadHud$Merc;-><init>()V

    return-void
.end method
