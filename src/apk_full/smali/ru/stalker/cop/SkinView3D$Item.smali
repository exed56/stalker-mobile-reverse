.class final Lru/stalker/cop/SkinView3D$Item;
.super Ljava/lang/Object;
.source "SkinView3D.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/cop/SkinView3D;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Item"
.end annotation


# instance fields
.field final desc:Ljava/lang/String;

.field final id:Ljava/lang/String;

.field final name:Ljava/lang/String;

.field final price:I

.field final rank:Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;Ljava/lang/String;Ljava/lang/String;ILjava/lang/String;)V
    .locals 0

    .line 32
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 33
    iput-object p1, p0, Lru/stalker/cop/SkinView3D$Item;->id:Ljava/lang/String;

    .line 34
    iput-object p2, p0, Lru/stalker/cop/SkinView3D$Item;->name:Ljava/lang/String;

    .line 35
    iput-object p3, p0, Lru/stalker/cop/SkinView3D$Item;->desc:Ljava/lang/String;

    .line 36
    iput p4, p0, Lru/stalker/cop/SkinView3D$Item;->price:I

    .line 37
    iput-object p5, p0, Lru/stalker/cop/SkinView3D$Item;->rank:Ljava/lang/String;

    return-void
.end method
