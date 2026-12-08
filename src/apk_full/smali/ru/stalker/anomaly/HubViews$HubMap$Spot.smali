.class final Lru/stalker/anomaly/HubViews$HubMap$Spot;
.super Ljava/lang/Object;
.source "HubViews.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/HubViews$HubMap;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Spot"
.end annotation


# instance fields
.field final game:Ljava/lang/String;

.field key:Ljava/lang/String;

.field final level:Ljava/lang/String;

.field final name:Ljava/lang/String;

.field final people:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lorg/json/JSONObject;",
            ">;"
        }
    .end annotation
.end field

.field shown:Z

.field final x:F

.field final y:F


# direct methods
.method constructor <init>(FFLjava/lang/String;Ljava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 226
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 221
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/HubViews$HubMap$Spot;->people:Ljava/util/List;

    .line 226
    iput p1, p0, Lru/stalker/anomaly/HubViews$HubMap$Spot;->x:F

    iput p2, p0, Lru/stalker/anomaly/HubViews$HubMap$Spot;->y:F

    iput-object p3, p0, Lru/stalker/anomaly/HubViews$HubMap$Spot;->game:Ljava/lang/String;

    iput-object p4, p0, Lru/stalker/anomaly/HubViews$HubMap$Spot;->level:Ljava/lang/String;

    iput-object p5, p0, Lru/stalker/anomaly/HubViews$HubMap$Spot;->name:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method sec()Ljava/lang/String;
    .locals 2

    .line 228
    iget-object v0, p0, Lru/stalker/anomaly/HubViews$HubMap$Spot;->game:Ljava/lang/String;

    iget-object v1, p0, Lru/stalker/anomaly/HubViews$HubMap$Spot;->level:Ljava/lang/String;

    invoke-static {v0, v1}, Lru/stalker/anomaly/SocialViews$SectionMap;->key(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    return-object v0
.end method
