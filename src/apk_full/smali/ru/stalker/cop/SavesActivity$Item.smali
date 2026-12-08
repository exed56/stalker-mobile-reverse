.class final Lru/stalker/cop/SavesActivity$Item;
.super Ljava/lang/Object;
.source "SavesActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/cop/SavesActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Item"
.end annotation


# instance fields
.field info:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/String;",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end field

.field local:Lru/stalker/cop/CloudSaves$Local;

.field name:Ljava/lang/String;

.field remote:Lru/stalker/cop/CloudSaves$Remote;


# direct methods
.method constructor <init>()V
    .locals 1

    .line 74
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 78
    sget-object v0, Ljava/util/Collections;->EMPTY_MAP:Ljava/util/Map;

    iput-object v0, p0, Lru/stalker/cop/SavesActivity$Item;->info:Ljava/util/Map;

    return-void
.end method


# virtual methods
.method at()J
    .locals 4

    .line 80
    iget-object v0, p0, Lru/stalker/cop/SavesActivity$Item;->local:Lru/stalker/cop/CloudSaves$Local;

    if-eqz v0, :cond_1

    iget-wide v0, v0, Lru/stalker/cop/CloudSaves$Local;->mtime:J

    iget-object v2, p0, Lru/stalker/cop/SavesActivity$Item;->remote:Lru/stalker/cop/CloudSaves$Remote;

    if-eqz v2, :cond_0

    iget-wide v2, v2, Lru/stalker/cop/CloudSaves$Remote;->at:J

    goto :goto_0

    :cond_0
    const-wide/16 v2, 0x0

    :goto_0
    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->max(JJ)J

    move-result-wide v0

    return-wide v0

    :cond_1
    iget-object v0, p0, Lru/stalker/cop/SavesActivity$Item;->remote:Lru/stalker/cop/CloudSaves$Remote;

    iget-wide v0, v0, Lru/stalker/cop/CloudSaves$Remote;->at:J

    return-wide v0
.end method

.method synced()Z
    .locals 4

    .line 81
    iget-object v0, p0, Lru/stalker/cop/SavesActivity$Item;->local:Lru/stalker/cop/CloudSaves$Local;

    if-eqz v0, :cond_0

    iget-object v1, p0, Lru/stalker/cop/SavesActivity$Item;->remote:Lru/stalker/cop/CloudSaves$Remote;

    if-eqz v1, :cond_0

    iget-wide v0, v0, Lru/stalker/cop/CloudSaves$Local;->size:J

    iget-object v2, p0, Lru/stalker/cop/SavesActivity$Item;->remote:Lru/stalker/cop/CloudSaves$Remote;

    iget-wide v2, v2, Lru/stalker/cop/CloudSaves$Remote;->size:J

    cmp-long v0, v0, v2

    if-nez v0, :cond_0

    iget-object v0, p0, Lru/stalker/cop/SavesActivity$Item;->local:Lru/stalker/cop/CloudSaves$Local;

    iget-wide v0, v0, Lru/stalker/cop/CloudSaves$Local;->mtime:J

    iget-object v2, p0, Lru/stalker/cop/SavesActivity$Item;->remote:Lru/stalker/cop/CloudSaves$Remote;

    iget-wide v2, v2, Lru/stalker/cop/CloudSaves$Remote;->at:J

    sub-long/2addr v0, v2

    invoke-static {v0, v1}, Ljava/lang/Math;->abs(J)J

    move-result-wide v0

    const-wide/16 v2, 0x7d0

    cmp-long v0, v0, v2

    if-gez v0, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method
