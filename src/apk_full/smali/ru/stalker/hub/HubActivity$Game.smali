.class final Lru/stalker/hub/HubActivity$Game;
.super Ljava/lang/Object;
.source "HubActivity.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/hub/HubActivity;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Game"
.end annotation


# instance fields
.field final accent:I

.field final desc:Ljava/lang/String;

.field final donate:Z

.field final hero:I

.field final id:Ljava/lang/String;

.field final logo:I

.field final mods:Z

.field final prefs:Ljava/lang/String;

.field final saves:Z

.field final tagline:Ljava/lang/String;

.field final tile:I

.field final title:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;IIILjava/lang/String;ZZZ)V
    .locals 0

    .line 59
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 60
    iput-object p1, p0, Lru/stalker/hub/HubActivity$Game;->id:Ljava/lang/String;

    iput-object p2, p0, Lru/stalker/hub/HubActivity$Game;->title:Ljava/lang/String;

    iput p3, p0, Lru/stalker/hub/HubActivity$Game;->accent:I

    iput-object p4, p0, Lru/stalker/hub/HubActivity$Game;->tagline:Ljava/lang/String;

    iput-object p5, p0, Lru/stalker/hub/HubActivity$Game;->desc:Ljava/lang/String;

    .line 61
    iput p6, p0, Lru/stalker/hub/HubActivity$Game;->hero:I

    iput p7, p0, Lru/stalker/hub/HubActivity$Game;->tile:I

    iput p8, p0, Lru/stalker/hub/HubActivity$Game;->logo:I

    iput-object p9, p0, Lru/stalker/hub/HubActivity$Game;->prefs:Ljava/lang/String;

    .line 62
    iput-boolean p10, p0, Lru/stalker/hub/HubActivity$Game;->mods:Z

    iput-boolean p11, p0, Lru/stalker/hub/HubActivity$Game;->saves:Z

    iput-boolean p12, p0, Lru/stalker/hub/HubActivity$Game;->donate:Z

    return-void
.end method


# virtual methods
.method localOnly()Z
    .locals 2

    .line 65
    const-string v0, "gamma"

    iget-object v1, p0, Lru/stalker/hub/HubActivity$Game;->id:Ljava/lang/String;

    invoke-virtual {v0, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v0

    return v0
.end method
