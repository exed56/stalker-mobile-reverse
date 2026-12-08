.class Lru/stalker/soc/MpLobby$2;
.super Ljava/lang/Object;
.source "MpLobby.java"

# interfaces
.implements Lru/stalker/soc/SkinView3D$Actions;


# annotations
.annotation system Ldalvik/annotation/EnclosingMethod;
    value = Lru/stalker/soc/MpLobby;->openSkins(Ljava/util/List;I)V
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x0
    name = null
.end annotation


# instance fields
.field final synthetic this$0:Lru/stalker/soc/MpLobby;


# direct methods
.method constructor <init>(Lru/stalker/soc/MpLobby;)V
    .locals 0

    .line 899
    iput-object p1, p0, Lru/stalker/soc/MpLobby$2;->this$0:Lru/stalker/soc/MpLobby;

    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method


# virtual methods
.method public balance()I
    .locals 2

    .line 902
    iget-object v0, p0, Lru/stalker/soc/MpLobby$2;->this$0:Lru/stalker/soc/MpLobby;

    invoke-static {v0}, Lru/stalker/soc/MpLobby;->-$$Nest$fgetbalance(Lru/stalker/soc/MpLobby;)J

    move-result-wide v0

    long-to-int v0, v0

    return v0
.end method

.method public buy(Lru/stalker/soc/SkinView3D$Item;Ljava/lang/Runnable;Ljava/lang/Runnable;)V
    .locals 6

    .line 903
    iget-object v0, p0, Lru/stalker/soc/MpLobby$2;->this$0:Lru/stalker/soc/MpLobby;

    iget-object v1, p1, Lru/stalker/soc/SkinView3D$Item;->id:Ljava/lang/String;

    iget-object v2, p1, Lru/stalker/soc/SkinView3D$Item;->name:Ljava/lang/String;

    iget v3, p1, Lru/stalker/soc/SkinView3D$Item;->price:I

    move-object v4, p2

    move-object v5, p3

    invoke-static/range {v0 .. v5}, Lru/stalker/soc/MpLobby;->-$$Nest$mbuySkin(Lru/stalker/soc/MpLobby;Ljava/lang/String;Ljava/lang/String;ILjava/lang/Runnable;Ljava/lang/Runnable;)V

    return-void
.end method

.method public close()V
    .locals 1

    .line 906
    iget-object v0, p0, Lru/stalker/soc/MpLobby$2;->this$0:Lru/stalker/soc/MpLobby;

    invoke-static {v0}, Lru/stalker/soc/MpLobby;->-$$Nest$mclose3D(Lru/stalker/soc/MpLobby;)V

    return-void
.end method

.method public owned(Lru/stalker/soc/SkinView3D$Item;)Z
    .locals 1

    .line 900
    iget v0, p1, Lru/stalker/soc/SkinView3D$Item;->price:I

    if-eqz v0, :cond_1

    iget-object v0, p0, Lru/stalker/soc/MpLobby$2;->this$0:Lru/stalker/soc/MpLobby;

    invoke-static {v0}, Lru/stalker/soc/MpLobby;->-$$Nest$fgetownedSkins(Lru/stalker/soc/MpLobby;)Ljava/util/Set;

    move-result-object v0

    iget-object p1, p1, Lru/stalker/soc/SkinView3D$Item;->id:Ljava/lang/String;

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

    .line 905
    iget-object v0, p0, Lru/stalker/soc/MpLobby$2;->this$0:Lru/stalker/soc/MpLobby;

    invoke-static {v0}, Lru/stalker/soc/MpLobby;->-$$Nest$mclose3D(Lru/stalker/soc/MpLobby;)V

    iget-object v0, p0, Lru/stalker/soc/MpLobby$2;->this$0:Lru/stalker/soc/MpLobby;

    invoke-static {v0}, Lru/stalker/soc/MpLobby;->-$$Nest$fgethost(Lru/stalker/soc/MpLobby;)Lru/stalker/soc/MpLobby$Host;

    move-result-object v0

    invoke-interface {v0}, Lru/stalker/soc/MpLobby$Host;->openTopup()V

    return-void
.end method

.method public wear(Lru/stalker/soc/SkinView3D$Item;)V
    .locals 2

    .line 904
    iget-object v0, p0, Lru/stalker/soc/MpLobby$2;->this$0:Lru/stalker/soc/MpLobby;

    iget-object v1, p1, Lru/stalker/soc/SkinView3D$Item;->id:Ljava/lang/String;

    iget-object p1, p1, Lru/stalker/soc/SkinView3D$Item;->name:Ljava/lang/String;

    invoke-static {v0, v1, p1}, Lru/stalker/soc/MpLobby;->-$$Nest$mwearSkin(Lru/stalker/soc/MpLobby;Ljava/lang/String;Ljava/lang/String;)V

    return-void
.end method

.method public worn(Lru/stalker/soc/SkinView3D$Item;)Z
    .locals 3

    .line 901
    iget-object p1, p1, Lru/stalker/soc/SkinView3D$Item;->id:Ljava/lang/String;

    iget-object v0, p0, Lru/stalker/soc/MpLobby$2;->this$0:Lru/stalker/soc/MpLobby;

    invoke-static {v0}, Lru/stalker/soc/MpLobby;->-$$Nest$fgetprefs(Lru/stalker/soc/MpLobby;)Landroid/content/SharedPreferences;

    move-result-object v0

    const-string v1, "mp_skin"

    const-string v2, "free_1"

    invoke-interface {v0, v1, v2}, Landroid/content/SharedPreferences;->getString(Ljava/lang/String;Ljava/lang/String;)Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p1, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    return p1
.end method
