.class final Lru/stalker/anomaly/CsHome$Hud;
.super Ljava/lang/Object;
.source "CsHome.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/CsHome;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Hud"
.end annotation


# instance fields
.field banner:Landroid/widget/TextView;

.field beta:Landroid/widget/TextView;

.field clock:Landroid/widget/TextView;

.field community:Lru/stalker/anomaly/CsHome$CommunityCard;

.field cop:Lru/stalker/anomaly/CsHome$GameCard;

.field donate:Landroid/widget/TextView;

.field give:Landroid/widget/TextView;

.field google:Lru/stalker/anomaly/CsHome$GoogleChip;

.field info:Landroid/widget/TextView;

.field lang:Lru/stalker/anomaly/CsHome$LangToggle;

.field final menu:[Landroid/widget/TextView;

.field mp:Landroid/widget/TextView;

.field news:Landroid/widget/TextView;

.field perm:Landroid/widget/TextView;

.field permButton:Landroid/widget/TextView;

.field place:Landroid/widget/TextView;

.field play:Landroid/widget/TextView;

.field shop:Landroid/widget/TextView;

.field site:Landroid/widget/TextView;

.field soc:Lru/stalker/anomaly/CsHome$GameCard;

.field status:Landroid/widget/TextView;

.field sub:Landroid/widget/TextView;

.field summary:Lru/stalker/anomaly/CsHome$Summary;

.field tag:Landroid/widget/TextView;

.field tagline:Landroid/widget/TextView;

.field tg:Landroid/widget/TextView;

.field update:Lru/stalker/anomaly/CsHome$GlowButton;

.field version:Landroid/widget/TextView;


# direct methods
.method constructor <init>()V
    .locals 1

    .line 95
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x4

    .line 98
    new-array v0, v0, [Landroid/widget/TextView;

    iput-object v0, p0, Lru/stalker/anomaly/CsHome$Hud;->menu:[Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method setRows([[Ljava/lang/String;)V
    .locals 1

    .line 108
    iget-object v0, p0, Lru/stalker/anomaly/CsHome$Hud;->summary:Lru/stalker/anomaly/CsHome$Summary;

    invoke-virtual {v0, p1}, Lru/stalker/anomaly/CsHome$Summary;->setRows([[Ljava/lang/String;)V

    return-void
.end method
