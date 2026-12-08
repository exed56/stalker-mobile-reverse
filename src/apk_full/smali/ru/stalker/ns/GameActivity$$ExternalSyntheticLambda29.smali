.class public final synthetic Lru/stalker/ns/GameActivity$$ExternalSyntheticLambda29;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/ns/GameActivity;

.field public final synthetic f$1:I

.field public final synthetic f$2:Landroid/content/SharedPreferences;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/ns/GameActivity;ILandroid/content/SharedPreferences;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/ns/GameActivity$$ExternalSyntheticLambda29;->f$0:Lru/stalker/ns/GameActivity;

    iput p2, p0, Lru/stalker/ns/GameActivity$$ExternalSyntheticLambda29;->f$1:I

    iput-object p3, p0, Lru/stalker/ns/GameActivity$$ExternalSyntheticLambda29;->f$2:Landroid/content/SharedPreferences;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 3

    .line 0
    iget-object v0, p0, Lru/stalker/ns/GameActivity$$ExternalSyntheticLambda29;->f$0:Lru/stalker/ns/GameActivity;

    iget v1, p0, Lru/stalker/ns/GameActivity$$ExternalSyntheticLambda29;->f$1:I

    iget-object v2, p0, Lru/stalker/ns/GameActivity$$ExternalSyntheticLambda29;->f$2:Landroid/content/SharedPreferences;

    invoke-virtual {v0, v1, v2}, Lru/stalker/ns/GameActivity;->lambda$watchDisplaySwitch$29$ru-stalker-ns-GameActivity(ILandroid/content/SharedPreferences;)V

    return-void
.end method
