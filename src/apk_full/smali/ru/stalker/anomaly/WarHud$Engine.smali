.class interface abstract Lru/stalker/anomaly/WarHud$Engine;
.super Ljava/lang/Object;
.source "WarHud.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/WarHud;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x608
    name = "Engine"
.end annotation


# virtual methods
.method public abstract inWorld()Z
.end method

.method public abstract kit(I)V
.end method

.method public abstract occupied()Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()",
            "Ljava/util/List<",
            "Landroid/graphics/RectF;",
            ">;"
        }
    .end annotation
.end method

.method public abstract poll()Ljava/lang/String;
.end method
