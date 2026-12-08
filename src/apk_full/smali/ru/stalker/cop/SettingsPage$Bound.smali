.class final Lru/stalker/cop/SettingsPage$Bound;
.super Ljava/lang/Object;
.source "SettingsPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/cop/SettingsPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Bound"
.end annotation


# instance fields
.field cost:Lru/stalker/cop/SettingsWidgets$CostView;

.field dot:Landroid/view/View;

.field o:Lru/stalker/cop/GameSettings$Opt;

.field seg:Lru/stalker/cop/SettingsWidgets$SegView;

.field sl:Lru/stalker/cop/SettingsWidgets$SliderView;

.field sw:Lru/stalker/cop/SettingsWidgets$SwitchView;

.field value:Landroid/widget/TextView;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 96
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lru/stalker/cop/SettingsPage-IA;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/cop/SettingsPage$Bound;-><init>()V

    return-void
.end method
