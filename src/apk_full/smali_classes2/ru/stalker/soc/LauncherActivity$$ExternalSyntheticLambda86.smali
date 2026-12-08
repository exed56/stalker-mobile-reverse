.class public final synthetic Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda86;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/soc/LauncherActivity;

.field public final synthetic f$1:Ljava/io/File;

.field public final synthetic f$2:Ljava/lang/String;

.field public final synthetic f$3:Ljava/io/File;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/soc/LauncherActivity;Ljava/io/File;Ljava/lang/String;Ljava/io/File;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda86;->f$0:Lru/stalker/soc/LauncherActivity;

    iput-object p2, p0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda86;->f$1:Ljava/io/File;

    iput-object p3, p0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda86;->f$2:Ljava/lang/String;

    iput-object p4, p0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda86;->f$3:Ljava/io/File;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda86;->f$0:Lru/stalker/soc/LauncherActivity;

    iget-object v1, p0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda86;->f$1:Ljava/io/File;

    iget-object v2, p0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda86;->f$2:Ljava/lang/String;

    iget-object v3, p0, Lru/stalker/soc/LauncherActivity$$ExternalSyntheticLambda86;->f$3:Ljava/io/File;

    invoke-virtual {v0, v1, v2, v3}, Lru/stalker/soc/LauncherActivity;->lambda$checkShopPacks$54$ru-stalker-soc-LauncherActivity(Ljava/io/File;Ljava/lang/String;Ljava/io/File;)V

    return-void
.end method
