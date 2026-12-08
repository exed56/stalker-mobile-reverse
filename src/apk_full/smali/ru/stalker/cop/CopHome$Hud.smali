.class final Lru/stalker/cop/CopHome$Hud;
.super Ljava/lang/Object;
.source "CopHome.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/cop/CopHome;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Hud"
.end annotation


# instance fields
.field banner:Landroid/widget/TextView;

.field beta:Landroid/widget/TextView;

.field clock:Landroid/widget/TextView;

.field community:Lru/stalker/cop/CopHome$CommunityCard;

.field cop:Lru/stalker/cop/CopHome$GameCard;

.field donate:Landroid/widget/TextView;

.field give:Landroid/widget/TextView;

.field google:Lru/stalker/cop/CopHome$GoogleChip;

.field info:Landroid/widget/TextView;

.field final menu:[Landroid/widget/TextView;

.field mode:Landroid/widget/TextView;

.field mp:Landroid/widget/TextView;

.field news:Landroid/widget/TextView;

.field perm:Landroid/widget/TextView;

.field permButton:Landroid/widget/TextView;

.field place:Landroid/widget/TextView;

.field play:Landroid/widget/TextView;

.field shop:Landroid/widget/TextView;

.field site:Landroid/widget/TextView;

.field soc:Lru/stalker/cop/CopHome$GameCard;

.field status:Landroid/widget/TextView;

.field sub:Landroid/widget/TextView;

.field summary:Lru/stalker/cop/CopHome$Summary;

.field tag:Landroid/widget/TextView;

.field tagline:Landroid/widget/TextView;

.field tg:Landroid/widget/TextView;

.field update:Lru/stalker/cop/CopHome$GlowButton;

.field version:Landroid/widget/TextView;


# direct methods
.method constructor <init>()V
    .locals 1

    .line 95
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    const/4 v0, 0x6

    .line 98
    new-array v0, v0, [Landroid/widget/TextView;

    iput-object v0, p0, Lru/stalker/cop/CopHome$Hud;->menu:[Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method setRows([[Ljava/lang/String;)V
    .locals 1

    .line 108
    iget-object v0, p0, Lru/stalker/cop/CopHome$Hud;->summary:Lru/stalker/cop/CopHome$Summary;

    invoke-virtual {v0, p1}, Lru/stalker/cop/CopHome$Summary;->setRows([[Ljava/lang/String;)V

    return-void
.end method
