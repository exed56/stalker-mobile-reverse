.class public final synthetic Lru/stalker/soc/WarPage$$ExternalSyntheticLambda68;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/WarPage;

.field public final synthetic f$1:Landroid/app/Dialog;

.field public final synthetic f$2:Lorg/json/JSONObject;

.field public final synthetic f$3:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/WarPage;Landroid/app/Dialog;Lorg/json/JSONObject;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/WarPage$$ExternalSyntheticLambda68;->f$0:Lru/stalker/soc/WarPage;

    iput-object p2, p0, Lru/stalker/soc/WarPage$$ExternalSyntheticLambda68;->f$1:Landroid/app/Dialog;

    iput-object p3, p0, Lru/stalker/soc/WarPage$$ExternalSyntheticLambda68;->f$2:Lorg/json/JSONObject;

    iput-object p4, p0, Lru/stalker/soc/WarPage$$ExternalSyntheticLambda68;->f$3:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/soc/WarPage$$ExternalSyntheticLambda68;->f$0:Lru/stalker/soc/WarPage;

    iget-object v1, p0, Lru/stalker/soc/WarPage$$ExternalSyntheticLambda68;->f$1:Landroid/app/Dialog;

    iget-object v2, p0, Lru/stalker/soc/WarPage$$ExternalSyntheticLambda68;->f$2:Lorg/json/JSONObject;

    iget-object v3, p0, Lru/stalker/soc/WarPage$$ExternalSyntheticLambda68;->f$3:Ljava/lang/String;

    invoke-virtual {v0, v1, v2, v3}, Lru/stalker/soc/WarPage;->lambda$pickClan$34$ru-stalker-soc-WarPage(Landroid/app/Dialog;Lorg/json/JSONObject;Ljava/lang/String;)V

    return-void
.end method
