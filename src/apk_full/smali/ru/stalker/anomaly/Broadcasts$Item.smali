.class final Lru/stalker/anomaly/Broadcasts$Item;
.super Ljava/lang/Object;
.source "Broadcasts.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/Broadcasts;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Item"
.end annotation


# instance fields
.field body:Ljava/lang/String;

.field final buttons:Ljava/util/List;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/List<",
            "Lru/stalker/anomaly/Broadcasts$Button;",
            ">;"
        }
    .end annotation
.end field

.field id:I

.field image:Landroid/graphics/Bitmap;

.field imageUrl:Ljava/lang/String;

.field kind:Ljava/lang/String;

.field show:Ljava/lang/String;

.field title:Ljava/lang/String;


# direct methods
.method constructor <init>()V
    .locals 1

    .line 47
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 54
    new-instance v0, Ljava/util/ArrayList;

    invoke-direct {v0}, Ljava/util/ArrayList;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/Broadcasts$Item;->buttons:Ljava/util/List;

    return-void
.end method
