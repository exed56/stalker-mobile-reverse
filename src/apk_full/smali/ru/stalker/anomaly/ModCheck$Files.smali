.class interface abstract Lru/stalker/anomaly/ModCheck$Files;
.super Ljava/lang/Object;
.source "ModCheck.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/ModCheck;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "Files"
.end annotation


# virtual methods
.method public abstract paths()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Ljava/lang/String;",
            ">;"
        }
    .end annotation
.end method

.method public abstract size(Ljava/lang/String;)J
.end method

.method public abstract text(Ljava/lang/String;)[B
.end method
