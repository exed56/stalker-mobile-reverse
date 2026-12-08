.class public final synthetic Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda22;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/GameActivity;

.field public final synthetic f$1:I

.field public final synthetic f$2:Landroid/content/SharedPreferences;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/GameActivity;ILandroid/content/SharedPreferences;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda22;->f$0:Lru/stalker/soc/GameActivity;

    iput p2, p0, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda22;->f$1:I

    iput-object p3, p0, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda22;->f$2:Landroid/content/SharedPreferences;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda22;->f$0:Lru/stalker/soc/GameActivity;

    iget v1, p0, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda22;->f$1:I

    iget-object v2, p0, Lru/stalker/soc/GameActivity$$ExternalSyntheticLambda22;->f$2:Landroid/content/SharedPreferences;

    invoke-virtual {v0, v1, v2}, Lru/stalker/soc/GameActivity;->lambda$watchDisplaySwitch$29$ru-stalker-soc-GameActivity(ILandroid/content/SharedPreferences;)V

    return-void
.end method
