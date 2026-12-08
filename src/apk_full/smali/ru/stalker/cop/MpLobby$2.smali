.class Lru/stalker/cop/MpLobby$2;
.super Ljava/lang/Object;
.source "MpLobby.java"

# interfaces
.implements Lru/stalker/cop/SkinView3D$Actions;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/cop/MpLobby;->openSkins(Ljava/util/List;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/cop/MpLobby;


# direct methods
.method constructor <init>(Lru/stalker/cop/MpLobby;)V
    .locals 0

    .line 894
    iput-object p1, p0, Lru/stalker/cop/MpLobby$2;->this$0:Lru/stalker/cop/MpLobby;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public balance()I
    .locals 2

    .line 897
    iget-object v0, p0, Lru/stalker/cop/MpLobby$2;->this$0:Lru/stalker/cop/MpLobby;

    invoke-static {v0}, Lru/stalker/cop/MpLobby;->-$$Nest$fgetbalance(Lru/stalker/cop/MpLobby;)J

    move-result-wide v0

    long-to-int v0, v0

    return v0
.end method

.method public buy(Lru/stalker/cop/SkinView3D$Item;Ljava/lang/Runnable;Ljava/lang/Runnable;)V
    .locals 6

    .line 898
    iget-object v0, p0, Lru/stalker/cop/MpLobby$2;->this$0:Lru/stalker/cop/MpLobby;

    iget-object v1, p1, Lru/stalker/cop/SkinView3D$Item;->id:Ljava/lang/String;

    iget-object v2, p1, Lru/stalker/cop/SkinView3D$Item;->name:Ljava/lang/String;

    iget v3, p1, Lru/stalker/cop/SkinView3D$Item;->price:I

    move-object v4, p2

    move-object v5, p3

    invoke-static/range {v0 .. v5}, Lru/stalker/cop/MpLobby;->-$$Nest$mbuySkin(Lru/stalker/cop/MpLobby;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Runnable;Ljava/lang/Runnable;)V

    return-void
.end method

.method public close()V
    .locals 1

    .line 901
    iget-object v0, p0, Lru/stalker/cop/MpLobby$2;->this$0:Lru/stalker/cop/MpLobby;

    invoke-static {v0}, Lru/stalker/cop/MpLobby;->-$$Nest$mclose3D(Lru/stalker/cop/MpLobby;)V

    return-void
.end method

.method public owned(Lru/stalker/cop/SkinView3D$Item;)Z
    .locals 1

    .line 895
    iget v0, p1, Lru/stalker/cop/SkinView3D$Item;->price:I

    if-eqz v0, :cond_1

    iget-object v0, p0, Lru/stalker/cop/MpLobby$2;->this$0:Lru/stalker/cop/MpLobby;

    invoke-static {v0}, Lru/stalker/cop/MpLobby;->-$$Nest$fgetownedSkins(Lru/stalker/cop/MpLobby;)Ljava/util/Set;

    move-result-object v0

    iget-object p1, p1, Lru/stalker/cop/SkinView3D$Item;->id:Ljava/lang/String;

    invoke-interface {v0, p1}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    :cond_0
    const/4 p1, 0x0

    return p1

    :cond_1
    :goto_0
    const/4 p1, 0x1

    return p1
.end method

.method public topup()V
    .locals 1

    .line 900
    iget-object v0, p0, Lru/stalker/cop/MpLobby$2;->this$0:Lru/stalker/cop/MpLobby;

    invoke-static {v0}, Lru/stalker/cop/MpLobby;->-$$Nest$mclose3D(Lru/stalker/cop/MpLobby;)V

    iget-object v0, p0, Lru/stalker/cop/MpLobby$2;->this$0:Lru/stalker/cop/MpLobby;

    invoke-static {v0}, Lru/stalker/cop/MpLobby;->-$$Nest$fgethost(Lru/stalker/cop/MpLobby;)Lru/stalker/cop/MpLobby$Host;

    move-result-object v0

    invoke-interface {v0}, Lru/stalker/cop/MpLobby$Host;->openTopup()V

    return-void
.end method

.method public wear(Lru/stalker/cop/SkinView3D$Item;)V
    .locals 2

    .line 899
    iget-object v0, p0, Lru/stalker/cop/MpLobby$2;->this$0:Lru/stalker/cop/MpLobby;

    iget-object v1, p1, Lru/stalker/cop/SkinView3D$Item;->id:Ljava/lang/String;

    iget-object p1, p1, Lru/stalker/cop/SkinView3D$Item;->name:Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lru/stalker/cop/MpLobby;->-$$Nest$mwearSkin(Lru/stalker/cop/MpLobby;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public worn(Lru/stalker/cop/SkinView3D$Item;)Z
    .locals 3

    .line 896
    iget-object p1, p1, Lru/stalker/cop/SkinView3D$Item;->id:Ljava/lang/String;

    iget-object v0, p0, Lru/stalker/cop/MpLobby$2;->this$0:Lru/stalker/cop/MpLobby;

    invoke-static {v0}, Lru/stalker/cop/MpLobby;->-$$Nest$fgetprefs(Lru/stalker/cop/MpLobby;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "mp_skin"

    const-string v2, "free_1"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method
