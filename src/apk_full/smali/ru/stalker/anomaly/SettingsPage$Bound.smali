.class final Lru/stalker/anomaly/SettingsPage$Bound;
.super Ljava/lang/Object;
.source "SettingsPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/SettingsPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Bound"
.end annotation


# instance fields
.field cost:Lru/stalker/anomaly/SettingsWidgets$CostView;

.field dot:Landroid/view/View;

.field o:Lru/stalker/anomaly/GameSettings$Opt;

.field seg:Lru/stalker/anomaly/SettingsWidgets$SegView;

.field sl:Lru/stalker/anomaly/SettingsWidgets$SliderView;

.field sw:Lru/stalker/anomaly/SettingsWidgets$SwitchView;

.field value:Landroid/widget/TextView;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 101
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lru/stalker/anomaly/SettingsPage-IA;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/SettingsPage$Bound;-><init>()V

    return-void
.end method
