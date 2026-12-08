.class final Lru/stalker/ts/SettingsPage$Bound;
.super Ljava/lang/Object;
.source "SettingsPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/ts/SettingsPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Bound"
.end annotation


# instance fields
.field cost:Lru/stalker/ts/SettingsWidgets$CostView;

.field dot:Landroid/view/View;

.field o:Lru/stalker/ts/GameSettings$Opt;

.field seg:Lru/stalker/ts/SettingsWidgets$SegView;

.field sl:Lru/stalker/ts/SettingsWidgets$SliderView;

.field sw:Lru/stalker/ts/SettingsWidgets$SwitchView;

.field value:Landroid/widget/TextView;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 96
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lru/stalker/ts/SettingsPage-IA;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/ts/SettingsPage$Bound;-><init>()V

    return-void
.end method
