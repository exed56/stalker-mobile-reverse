.class final Lru/stalker/ns/SettingsPage$Bound;
.super Ljava/lang/Object;
.source "SettingsPage.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/ns/SettingsPage;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1a
    name = "Bound"
.end annotation


# instance fields
.field cost:Lru/stalker/ns/SettingsWidgets$CostView;

.field dot:Landroid/view/View;

.field o:Lru/stalker/ns/GameSettings$Opt;

.field seg:Lru/stalker/ns/SettingsWidgets$SegView;

.field sl:Lru/stalker/ns/SettingsWidgets$SliderView;

.field sw:Lru/stalker/ns/SettingsWidgets$SwitchView;

.field value:Landroid/widget/TextView;


# direct methods
.method private constructor <init>()V
    .locals 0

    .line 97
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method synthetic constructor <init>(Lru/stalker/ns/SettingsPage-IA;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/ns/SettingsPage$Bound;-><init>()V

    return-void
.end method
