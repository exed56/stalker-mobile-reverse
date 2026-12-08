.class public final synthetic Lru/stalker/ts/WarPage$$ExternalSyntheticLambda95;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Lru/stalker/ts/WarPage$Callback;


# instance fields
.field public final synthetic f$0:Lru/stalker/ts/WarPage;

.field public final synthetic f$1:Landroid/widget/LinearLayout;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Landroid/app/Dialog;

.field public final synthetic f$4:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ts/WarPage;Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/app/Dialog;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ts/WarPage$$ExternalSyntheticLambda95;->f$0:Lru/stalker/ts/WarPage;

    iput-object p2, p0, Lru/stalker/ts/WarPage$$ExternalSyntheticLambda95;->f$1:Landroid/widget/LinearLayout;

    iput-object p3, p0, Lru/stalker/ts/WarPage$$ExternalSyntheticLambda95;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lru/stalker/ts/WarPage$$ExternalSyntheticLambda95;->f$3:Landroid/app/Dialog;

    iput-object p5, p0, Lru/stalker/ts/WarPage$$ExternalSyntheticLambda95;->f$4:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final done(Lru/stalker/ts/ShopApi$Reply;)V
    .locals 6

    .line 0
    iget-object v0, p0, Lru/stalker/ts/WarPage$$ExternalSyntheticLambda95;->f$0:Lru/stalker/ts/WarPage;

    iget-object v1, p0, Lru/stalker/ts/WarPage$$ExternalSyntheticLambda95;->f$1:Landroid/widget/LinearLayout;

    iget-object v2, p0, Lru/stalker/ts/WarPage$$ExternalSyntheticLambda95;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lru/stalker/ts/WarPage$$ExternalSyntheticLambda95;->f$3:Landroid/app/Dialog;

    iget-object v4, p0, Lru/stalker/ts/WarPage$$ExternalSyntheticLambda95;->f$4:Ljava/lang/String;

    move-object v5, p1

    invoke-virtual/range {v0 .. v5}, Lru/stalker/ts/WarPage;->lambda$pickClan$35$ru-stalker-ts-WarPage(Landroid/widget/LinearLayout;Ljava/lang/String;Landroid/app/Dialog;Ljava/lang/String;Lru/stalker/ts/ShopApi$Reply;)V

    return-void
.end method
