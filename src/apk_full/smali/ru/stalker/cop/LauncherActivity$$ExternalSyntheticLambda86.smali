.class public final synthetic Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda86;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/LauncherActivity;

.field public final synthetic f$1:Ljava/io/File;

.field public final synthetic f$2:I

.field public final synthetic f$3:Landroid/widget/TextView;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/LauncherActivity;Ljava/io/File;ILandroid/widget/TextView;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda86;->f$0:Lru/stalker/cop/LauncherActivity;

    iput-object p2, p0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda86;->f$1:Ljava/io/File;

    iput p3, p0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda86;->f$2:I

    iput-object p4, p0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda86;->f$3:Landroid/widget/TextView;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 4

    .line 0
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda86;->f$0:Lru/stalker/cop/LauncherActivity;

    iget-object v1, p0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda86;->f$1:Ljava/io/File;

    iget v2, p0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda86;->f$2:I

    iget-object v3, p0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda86;->f$3:Landroid/widget/TextView;

    invoke-virtual {v0, v1, v2, v3}, Lru/stalker/cop/LauncherActivity;->lambda$updateFound$67$ru-stalker-cop-LauncherActivity(Ljava/io/File;ILandroid/widget/TextView;)V

    return-void
.end method
