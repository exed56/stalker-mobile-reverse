.class final Lru/stalker/cs/CsHome$GoogleChip;
.super Ljava/lang/Object;
.source "CsHome.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/cs/CsHome;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "GoogleChip"
.end annotation


# static fields
.field static final HIDDEN:I = 0x0

.field static final LINK:I = 0x1

.field static final LINKED:I = 0x3

.field static final RESTORE:I = 0x2


# instance fields
.field private busy:Z

.field private email:Ljava/lang/String;

.field private final icon:Lru/stalker/cs/CsHome$GoogleIcon;

.field private state:I

.field final view:Lru/stalker/cs/CsHome$GlowButton;


# direct methods
.method constructor <init>(Landroid/content/Context;)V
    .locals 2

    .line 842
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 837
    new-instance v0, Lru/stalker/cs/CsHome$GoogleIcon;

    invoke-direct {v0}, Lru/stalker/cs/CsHome$GoogleIcon;-><init>()V

    iput-object v0, p0, Lru/stalker/cs/CsHome$GoogleChip;->icon:Lru/stalker/cs/CsHome$GoogleIcon;

    const/4 v1, 0x0

    .line 838
    iput v1, p0, Lru/stalker/cs/CsHome$GoogleChip;->state:I

    .line 840
    const-string v1, ""

    iput-object v1, p0, Lru/stalker/cs/CsHome$GoogleChip;->email:Ljava/lang/String;

    .line 843
    const-string v1, "\u0412\u043e\u0439\u0442\u0438"

    invoke-static {p1, v1, v0}, Lru/stalker/cs/CsHome;->socialButton(Landroid/content/Context;Ljava/lang/String;Landroid/graphics/drawable/Drawable;)Lru/stalker/cs/CsHome$GlowButton;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/cs/CsHome$GoogleChip;->view:Lru/stalker/cs/CsHome$GlowButton;

    const/16 v0, 0x8

    .line 844
    invoke-virtual {p1, v0}, Lru/stalker/cs/CsHome$GlowButton;->setVisibility(I)V

    return-void
.end method

.method private update()V
    .locals 5

    .line 863
    iget-object v0, p0, Lru/stalker/cs/CsHome$GoogleChip;->view:Lru/stalker/cs/CsHome$GlowButton;

    iget v1, p0, Lru/stalker/cs/CsHome$GoogleChip;->state:I

    const/4 v2, 0x0

    if-nez v1, :cond_0

    const/16 v1, 0x8

    goto :goto_0

    :cond_0
    move v1, v2

    :goto_0
    invoke-virtual {v0, v1}, Lru/stalker/cs/CsHome$GlowButton;->setVisibility(I)V

    .line 864
    iget-object v0, p0, Lru/stalker/cs/CsHome$GoogleChip;->view:Lru/stalker/cs/CsHome$GlowButton;

    iget-boolean v1, p0, Lru/stalker/cs/CsHome$GoogleChip;->busy:Z

    const/4 v3, 0x3

    if-eqz v1, :cond_1

    const-string v1, "\u0412\u0445\u043e\u0434\u2026"

    goto :goto_1

    :cond_1
    iget v1, p0, Lru/stalker/cs/CsHome$GoogleChip;->state:I

    if-ne v1, v3, :cond_2

    const-string v1, "\u0413\u0443\u0433\u043b"

    goto :goto_1

    :cond_2
    const-string v1, "\u0412\u043e\u0439\u0442\u0438"

    :goto_1
    invoke-virtual {v0, v1}, Lru/stalker/cs/CsHome$GlowButton;->setText(Ljava/lang/CharSequence;)V

    .line 865
    iget-object v0, p0, Lru/stalker/cs/CsHome$GoogleChip;->view:Lru/stalker/cs/CsHome$GlowButton;

    iget-boolean v1, p0, Lru/stalker/cs/CsHome$GoogleChip;->busy:Z

    const/4 v4, 0x1

    xor-int/2addr v1, v4

    invoke-virtual {v0, v1}, Lru/stalker/cs/CsHome$GlowButton;->setEnabled(Z)V

    .line 866
    iget-object v0, p0, Lru/stalker/cs/CsHome$GoogleChip;->icon:Lru/stalker/cs/CsHome$GoogleIcon;

    iget v1, p0, Lru/stalker/cs/CsHome$GoogleChip;->state:I

    if-ne v1, v3, :cond_3

    move v2, v4

    :cond_3
    iput-boolean v2, v0, Lru/stalker/cs/CsHome$GoogleIcon;->linked:Z

    .line 867
    iget-object v0, p0, Lru/stalker/cs/CsHome$GoogleChip;->icon:Lru/stalker/cs/CsHome$GoogleIcon;

    invoke-virtual {v0}, Lru/stalker/cs/CsHome$GoogleIcon;->invalidateSelf()V

    return-void
.end method


# virtual methods
.method email()Ljava/lang/String;
    .locals 1

    .line 849
    iget-object v0, p0, Lru/stalker/cs/CsHome$GoogleChip;->email:Ljava/lang/String;

    return-object v0
.end method

.method set(ILjava/lang/String;)V
    .locals 0

    .line 852
    iput p1, p0, Lru/stalker/cs/CsHome$GoogleChip;->state:I

    if-nez p2, :cond_0

    .line 853
    const-string p2, ""

    :cond_0
    iput-object p2, p0, Lru/stalker/cs/CsHome$GoogleChip;->email:Ljava/lang/String;

    .line 854
    invoke-direct {p0}, Lru/stalker/cs/CsHome$GoogleChip;->update()V

    return-void
.end method

.method setBusy(Z)V
    .locals 0

    .line 858
    iput-boolean p1, p0, Lru/stalker/cs/CsHome$GoogleChip;->busy:Z

    .line 859
    invoke-direct {p0}, Lru/stalker/cs/CsHome$GoogleChip;->update()V

    return-void
.end method

.method state()I
    .locals 1

    .line 847
    iget v0, p0, Lru/stalker/cs/CsHome$GoogleChip;->state:I

    return v0
.end method
