.class final Lru/stalker/cop/CloudSaves$Slot;
.super Ljava/lang/Object;
.source "CloudSaves.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/cop/CloudSaves;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Slot"
.end annotation


# instance fields
.field final dir:Ljava/io/File;

.field final game:Ljava/lang/String;

.field final key:Ljava/lang/String;

.field final mod:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/io/File;)V
    .locals 2

    .line 161
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 162
    iput-object p1, p0, Lru/stalker/cop/CloudSaves$Slot;->game:Ljava/lang/String;

    .line 163
    iput-object p2, p0, Lru/stalker/cop/CloudSaves$Slot;->mod:Ljava/lang/String;

    .line 164
    iput-object p3, p0, Lru/stalker/cop/CloudSaves$Slot;->dir:Ljava/io/File;

    .line 165
    invoke-static {}, Lru/stalker/cop/CloudSaves;->-$$Nest$sfgetapp()Landroid/content/Context;

    move-result-object p3

    invoke-static {p3}, Lru/stalker/cop/SocialApi;->id(Landroid/content/Context;)Ljava/lang/String;

    move-result-object p3

    invoke-virtual {p2}, Ljava/lang/String;->isEmpty()Z

    move-result v0

    const-string v1, ":"

    if-eqz v0, :cond_0

    const-string p2, ""

    goto :goto_0

    :cond_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0, v1}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p2

    :goto_0
    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0, p2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    iput-object p1, p0, Lru/stalker/cop/CloudSaves$Slot;->key:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method query()Ljava/lang/String;
    .locals 5

    .line 168
    invoke-static {}, Lru/stalker/cop/CloudSaves;->-$$Nest$sfgetapp()Landroid/content/Context;

    move-result-object v0

    invoke-static {v0}, Lru/stalker/cop/SocialApi;->id(Landroid/content/Context;)Ljava/lang/String;

    move-result-object v0

    iget-object v1, p0, Lru/stalker/cop/CloudSaves$Slot;->game:Ljava/lang/String;

    iget-object v2, p0, Lru/stalker/cop/CloudSaves$Slot;->mod:Ljava/lang/String;

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "id="

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "&g="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, "&m="

    invoke-virtual {v3, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
