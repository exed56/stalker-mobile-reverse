.class Lru/stalker/anomaly/ModManager$6;
.super Ljava/lang/Object;
.source "ModManager.java"

# interfaces
.implements Lru/stalker/anomaly/ModImport$Progress;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/anomaly/ModManager;->importForCatalog(Lru/stalker/anomaly/ModDownload$Mod;Landroid/net/Uri;)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/anomaly/ModManager;


# direct methods
.method constructor <init>(Lru/stalker/anomaly/ModManager;)V
    .locals 0

    .line 1989
    iput-object p1, p0, Lru/stalker/anomaly/ModManager$6;->this$0:Lru/stalker/anomaly/ModManager;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public cancelled()Z
    .locals 1

    .line 1996
    iget-object v0, p0, Lru/stalker/anomaly/ModManager$6;->this$0:Lru/stalker/anomaly/ModManager;

    invoke-static {v0}, Lru/stalker/anomaly/ModManager;->-$$Nest$fgetimportCancel(Lru/stalker/anomaly/ModManager;)Z

    move-result v0

    return v0
.end method

.method public stage(Ljava/lang/String;JJ)V
    .locals 1

    .line 1991
    iget-object v0, p0, Lru/stalker/anomaly/ModManager$6;->this$0:Lru/stalker/anomaly/ModManager;

    invoke-static {v0, p1}, Lru/stalker/anomaly/ModManager;->-$$Nest$fputimportStage(Lru/stalker/anomaly/ModManager;Ljava/lang/String;)V

    .line 1992
    iget-object p1, p0, Lru/stalker/anomaly/ModManager$6;->this$0:Lru/stalker/anomaly/ModManager;

    invoke-static {p1, p2, p3}, Lru/stalker/anomaly/ModManager;->-$$Nest$fputimportDone(Lru/stalker/anomaly/ModManager;J)V

    .line 1993
    iget-object p1, p0, Lru/stalker/anomaly/ModManager$6;->this$0:Lru/stalker/anomaly/ModManager;

    invoke-static {p1, p4, p5}, Lru/stalker/anomaly/ModManager;->-$$Nest$fputimportTotal(Lru/stalker/anomaly/ModManager;J)V

    return-void
.end method
