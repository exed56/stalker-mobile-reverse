.class final Lru/stalker/anomaly/WarHud$Row;
.super Ljava/lang/Object;
.source "WarHud.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/WarHud;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Row"
.end annotation


# instance fields
.field a:I

.field alive:Z

.field b:I

.field d:I

.field k:I

.field me:Z

.field name:Ljava/lang/String;

.field team:I


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 108
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lru/stalker/anomaly/WarHud-IA;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/WarHud$Row;-><init>()V

    return-void
.end method
