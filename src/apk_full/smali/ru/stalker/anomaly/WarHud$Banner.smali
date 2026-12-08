.class final Lru/stalker/anomaly/WarHud$Banner;
.super Ljava/lang/Object;
.source "WarHud.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/WarHud;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Banner"
.end annotation


# instance fields
.field at:J

.field badge:Ljava/lang/String;

.field big:Ljava/lang/String;

.field color:I

.field dur:J

.field icon:I

.field major:Z

.field small:Ljava/lang/String;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 124
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lru/stalker/anomaly/WarHud-IA;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/WarHud$Banner;-><init>()V

    return-void
.end method
