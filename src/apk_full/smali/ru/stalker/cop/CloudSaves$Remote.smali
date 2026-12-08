.class final Lru/stalker/cop/CloudSaves$Remote;
.super Ljava/lang/Object;
.source "CloudSaves.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/cop/CloudSaves;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Remote"
.end annotation


# instance fields
.field final at:J

.field final name:Ljava/lang/String;

.field final size:J

.field final state:Z

.field final thumb:Z


# direct methods
.method constructor <init>(Lorg/json/JSONObject;)V
    .locals 2

    .line 203
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 204
    const-string v0, "name"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optString(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    iput-object v0, p0, Lru/stalker/cop/CloudSaves$Remote;->name:Ljava/lang/String;

    .line 205
    const-string v0, "size"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v0

    iput-wide v0, p0, Lru/stalker/cop/CloudSaves$Remote;->size:J

    .line 206
    const-string v0, "at"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optLong(Ljava/lang/String;)J

    move-result-wide v0

    iput-wide v0, p0, Lru/stalker/cop/CloudSaves$Remote;->at:J

    .line 207
    const-string v0, "thumb"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result v0

    iput-boolean v0, p0, Lru/stalker/cop/CloudSaves$Remote;->thumb:Z

    .line 208
    const-string v0, "state"

    invoke-virtual {p1, v0}, Lorg/json/JSONObject;->optBoolean(Ljava/lang/String;)Z

    move-result p1

    iput-boolean p1, p0, Lru/stalker/cop/CloudSaves$Remote;->state:Z

    return-void
.end method
