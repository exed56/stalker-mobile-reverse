.class interface abstract Lru/stalker/soc/HelpCall$Host;
.super Ljava/lang/Object;
.source "HelpCall.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/soc/HelpCall;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "Host"
.end annotation


# virtual methods
.method public abstract allowed()Z
.end method

.method public abstract coopMode()I
.end method

.method public abstract goHelp(Lorg/json/JSONObject;)V
.end method

.method public abstract guests()I
.end method

.method public abstract level()Ljava/lang/String;
.end method

.method public abstract openSquad(Lorg/json/JSONObject;)V
.end method

.method public abstract quickSave()V
.end method

.method public abstract roomId()Ljava/lang/String;
.end method

.method public abstract squadMode()Ljava/lang/String;
.end method

.method public abstract visibleNow()Z
.end method
