.class public final synthetic Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda32;
.super Ljava/lang/Object;
.source "D8$$SyntheticClass"

# interfaces
.implements Ljava/lang/Runnable;


# instance fields
.field public final synthetic f$0:Lru/stalker/cop/LauncherActivity;

.field public final synthetic f$1:I

.field public final synthetic f$2:Landroid/widget/TextView;

.field public final synthetic f$3:Z

.field public final synthetic f$4:Ljava/io/File;

.field public final synthetic f$5:Ljava/lang/String;

.field public final synthetic f$6:Ljava/lang/String;


# direct methods
.method public synthetic constructor <init>(Lru/stalker/cop/LauncherActivity;ILandroid/widget/TextView;ZLjava/io/File;Ljava/lang/String;Ljava/lang/String;)V
    .locals 0

    .line 0
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda32;->f$0:Lru/stalker/cop/LauncherActivity;

    iput p2, p0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda32;->f$1:I

    iput-object p3, p0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda32;->f$2:Landroid/widget/TextView;

    iput-boolean p4, p0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda32;->f$3:Z

    iput-object p5, p0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda32;->f$4:Ljava/io/File;

    iput-object p6, p0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda32;->f$5:Ljava/lang/String;

    iput-object p7, p0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda32;->f$6:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method public final run()V
    .locals 7

    .line 0
    iget-object v0, p0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda32;->f$0:Lru/stalker/cop/LauncherActivity;

    iget v1, p0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda32;->f$1:I

    iget-object v2, p0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda32;->f$2:Landroid/widget/TextView;

    iget-boolean v3, p0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda32;->f$3:Z

    iget-object v4, p0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda32;->f$4:Ljava/io/File;

    iget-object v5, p0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda32;->f$5:Ljava/lang/String;

    iget-object v6, p0, Lru/stalker/cop/LauncherActivity$$ExternalSyntheticLambda32;->f$6:Ljava/lang/String;

    invoke-virtual/range {v0 .. v6}, Lru/stalker/cop/LauncherActivity;->lambda$updateFound$66$ru-stalker-cop-LauncherActivity(ILandroid/widget/TextView;ZLjava/io/File;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method
