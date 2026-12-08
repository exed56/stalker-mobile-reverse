.class synthetic Lorg/libtorrent4j/SessionManager$6;
.super Ljava/lang/Object;
.source "SessionManager.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lorg/libtorrent4j/SessionManager;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$org$libtorrent4j$alerts$AlertType:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 1176
    invoke-static {}, Lorg/libtorrent4j/alerts/AlertType;->values()[Lorg/libtorrent4j/alerts/AlertType;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lorg/libtorrent4j/SessionManager$6;->$SwitchMap$org$libtorrent4j$alerts$AlertType:[I

    :try_start_0
    sget-object v1, Lorg/libtorrent4j/alerts/AlertType;->SESSION_STATS:Lorg/libtorrent4j/alerts/AlertType;

    invoke-virtual {v1}, Lorg/libtorrent4j/alerts/AlertType;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    sget-object v0, Lorg/libtorrent4j/SessionManager$6;->$SwitchMap$org$libtorrent4j$alerts$AlertType:[I

    sget-object v1, Lorg/libtorrent4j/alerts/AlertType;->PORTMAP:Lorg/libtorrent4j/alerts/AlertType;

    invoke-virtual {v1}, Lorg/libtorrent4j/alerts/AlertType;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :try_start_2
    sget-object v0, Lorg/libtorrent4j/SessionManager$6;->$SwitchMap$org$libtorrent4j$alerts$AlertType:[I

    sget-object v1, Lorg/libtorrent4j/alerts/AlertType;->PORTMAP_ERROR:Lorg/libtorrent4j/alerts/AlertType;

    invoke-virtual {v1}, Lorg/libtorrent4j/alerts/AlertType;->ordinal()I

    move-result v1

    const/4 v2, 0x3

    aput v2, v0, v1
    :try_end_2
    .catch Ljava/lang/NoSuchFieldError; {:try_start_2 .. :try_end_2} :catch_2

    :catch_2
    :try_start_3
    sget-object v0, Lorg/libtorrent4j/SessionManager$6;->$SwitchMap$org$libtorrent4j$alerts$AlertType:[I

    sget-object v1, Lorg/libtorrent4j/alerts/AlertType;->LISTEN_SUCCEEDED:Lorg/libtorrent4j/alerts/AlertType;

    invoke-virtual {v1}, Lorg/libtorrent4j/alerts/AlertType;->ordinal()I

    move-result v1

    const/4 v2, 0x4

    aput v2, v0, v1
    :try_end_3
    .catch Ljava/lang/NoSuchFieldError; {:try_start_3 .. :try_end_3} :catch_3

    :catch_3
    :try_start_4
    sget-object v0, Lorg/libtorrent4j/SessionManager$6;->$SwitchMap$org$libtorrent4j$alerts$AlertType:[I

    sget-object v1, Lorg/libtorrent4j/alerts/AlertType;->EXTERNAL_IP:Lorg/libtorrent4j/alerts/AlertType;

    invoke-virtual {v1}, Lorg/libtorrent4j/alerts/AlertType;->ordinal()I

    move-result v1

    const/4 v2, 0x5

    aput v2, v0, v1
    :try_end_4
    .catch Ljava/lang/NoSuchFieldError; {:try_start_4 .. :try_end_4} :catch_4

    :catch_4
    :try_start_5
    sget-object v0, Lorg/libtorrent4j/SessionManager$6;->$SwitchMap$org$libtorrent4j$alerts$AlertType:[I

    sget-object v1, Lorg/libtorrent4j/alerts/AlertType;->ADD_TORRENT:Lorg/libtorrent4j/alerts/AlertType;

    invoke-virtual {v1}, Lorg/libtorrent4j/alerts/AlertType;->ordinal()I

    move-result v1

    const/4 v2, 0x6

    aput v2, v0, v1
    :try_end_5
    .catch Ljava/lang/NoSuchFieldError; {:try_start_5 .. :try_end_5} :catch_5

    :catch_5
    return-void
.end method
