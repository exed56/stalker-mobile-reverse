.class final Lru/stalker/anomaly/ModArt;
.super Ljava/lang/Object;
.source "ModArt.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/anomaly/ModArt$Flow;,
        Lru/stalker/anomaly/ModArt$Frame;,
        Lru/stalker/anomaly/ModArt$Hazard;,
        Lru/stalker/anomaly/ModArt$Ring;,
        Lru/stalker/anomaly/ModArt$CoverView;
    }
.end annotation


# static fields
.field private static final CACHE:Landroid/util/LruCache;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Landroid/util/LruCache<",
            "Ljava/lang/String;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field


# direct methods
.method static constructor <clinit>()V
    .locals 2

    .line 22
    new-instance v0, Lru/stalker/anomaly/ModArt$1;

    const/high16 v1, 0x1800000

    invoke-direct {v0, v1}, Lru/stalker/anomaly/ModArt$1;-><init>(I)V

    sput-object v0, Lru/stalker/anomaly/ModArt;->CACHE:Landroid/util/LruCache;

    return-void
.end method

.method constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static coverFor(Lru/stalker/anomaly/ModCheck$Report;)Ljava/lang/String;
    .locals 3

    .line 59
    const-string v0, "cover_generic"

    if-nez p0, :cond_0

    return-object v0

    .line 60
    :cond_0
    iget-object v1, p0, Lru/stalker/anomaly/ModCheck$Report;->tags:Ljava/util/List;

    const-string v2, "\u041e\u0440\u0443\u0436\u0438\u0435"

    invoke-interface {v1, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    const-string p0, "cover_weapons"

    return-object p0

    .line 61
    :cond_1
    iget-object v1, p0, Lru/stalker/anomaly/ModCheck$Report;->tags:Ljava/util/List;

    const-string v2, "\u0418\u043d\u0442\u0435\u0440\u0444\u0435\u0439\u0441"

    invoke-interface {v1, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_2

    iget v1, p0, Lru/stalker/anomaly/ModCheck$Report;->scripts:I

    const/4 v2, 0x5

    if-ge v1, v2, :cond_2

    const-string p0, "cover_ui"

    return-object p0

    .line 62
    :cond_2
    iget v1, p0, Lru/stalker/anomaly/ModCheck$Report;->sounds:I

    iget v2, p0, Lru/stalker/anomaly/ModCheck$Report;->textures:I

    if-le v1, v2, :cond_3

    iget v1, p0, Lru/stalker/anomaly/ModCheck$Report;->sounds:I

    iget v2, p0, Lru/stalker/anomaly/ModCheck$Report;->scripts:I

    if-le v1, v2, :cond_3

    const-string p0, "cover_sound"

    return-object p0

    .line 63
    :cond_3
    iget v1, p0, Lru/stalker/anomaly/ModCheck$Report;->scripts:I

    if-lez v1, :cond_4

    iget v1, p0, Lru/stalker/anomaly/ModCheck$Report;->scripts:I

    iget v2, p0, Lru/stalker/anomaly/ModCheck$Report;->textures:I

    div-int/lit8 v2, v2, 0x14

    if-lt v1, v2, :cond_4

    const-string p0, "cover_gameplay"

    return-object p0

    .line 64
    :cond_4
    iget v1, p0, Lru/stalker/anomaly/ModCheck$Report;->textures:I

    if-gtz v1, :cond_6

    iget p0, p0, Lru/stalker/anomaly/ModCheck$Report;->shaders:I

    if-lez p0, :cond_5

    goto :goto_0

    :cond_5
    return-object v0

    :cond_6
    :goto_0
    const-string p0, "cover_graphics"

    return-object p0
.end method

.method static get(Landroid/content/Context;Ljava/lang/String;)Landroid/graphics/Bitmap;
    .locals 3

    const-string v0, "anomaly/mods/"

    .line 27
    sget-object v1, Lru/stalker/anomaly/ModArt;->CACHE:Landroid/util/LruCache;

    invoke-virtual {v1, p1}, Landroid/util/LruCache;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Bitmap;

    if-eqz v2, :cond_0

    return-object v2

    .line 29
    :cond_0
    :try_start_0
    invoke-virtual {p0}, Landroid/content/Context;->getAssets()Landroid/content/res/AssetManager;

    move-result-object p0

    new-instance v2, Ljava/lang/StringBuilder;

    invoke-direct {v2, v0}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v2, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    const-string v0, ".webp"

    invoke-virtual {v2, v0}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v2}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v0

    invoke-virtual {p0, v0}, Landroid/content/res/AssetManager;->open(Ljava/lang/String;)Ljava/io/InputStream;

    move-result-object p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    .line 30
    :try_start_1
    invoke-static {p0}, Landroid/graphics/BitmapFactory;->decodeStream(Ljava/io/InputStream;)Landroid/graphics/Bitmap;

    move-result-object v0
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_0

    if-eqz p0, :cond_1

    .line 31
    :try_start_2
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_2
    .catch Ljava/lang/Exception; {:try_start_2 .. :try_end_2} :catch_0

    :cond_1
    if-eqz v0, :cond_2

    .line 34
    invoke-virtual {v1, p1, v0}, Landroid/util/LruCache;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    :cond_2
    return-object v0

    :catchall_0
    move-exception p1

    if-eqz p0, :cond_3

    .line 29
    :try_start_3
    invoke-virtual {p0}, Ljava/io/InputStream;->close()V
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_1

    goto :goto_0

    :catchall_1
    move-exception p0

    :try_start_4
    invoke-virtual {p1, p0}, Ljava/lang/Throwable;->addSuppressed(Ljava/lang/Throwable;)V

    :cond_3
    :goto_0
    throw p1
    :try_end_4
    .catch Ljava/lang/Exception; {:try_start_4 .. :try_end_4} :catch_0

    :catch_0
    const/4 p0, 0x0

    return-object p0
.end method

.method static tagIcon(Ljava/lang/String;)Ljava/lang/String;
    .locals 2

    .line 40
    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    invoke-virtual {p0}, Ljava/lang/String;->hashCode()I

    move-result v0

    const/4 v1, -0x1

    sparse-switch v0, :sswitch_data_0

    goto/16 :goto_0

    :sswitch_0
    const-string v0, "\u0428\u0435\u0439\u0434\u0435\u0440\u044b \u041f\u041a"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_0

    goto/16 :goto_0

    :cond_0
    const/16 v1, 0xb

    goto/16 :goto_0

    :sswitch_1
    const-string v0, "\u0421\u0446\u0435\u043d\u0430\u0440\u0438\u0438"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_1

    goto/16 :goto_0

    :cond_1
    const/16 v1, 0xa

    goto/16 :goto_0

    :sswitch_2
    const-string v0, "\u0422\u0435\u043a\u0441\u0442\u0443\u0440\u044b"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_2

    goto/16 :goto_0

    :cond_2
    const/16 v1, 0x9

    goto/16 :goto_0

    :sswitch_3
    const-string v0, "\u0422\u0435\u043a\u0441\u0442\u044b"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_3

    goto/16 :goto_0

    :cond_3
    const/16 v1, 0x8

    goto/16 :goto_0

    :sswitch_4
    const-string v0, "\u041e\u0440\u0443\u0436\u0438\u0435"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_4

    goto :goto_0

    :cond_4
    const/4 v1, 0x7

    goto :goto_0

    :sswitch_5
    const-string v0, "\u041c\u043e\u0434\u0435\u043b\u0438"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_5

    goto :goto_0

    :cond_5
    const/4 v1, 0x6

    goto :goto_0

    :sswitch_6
    const-string v0, "\u0417\u0432\u0443\u043a"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_6

    goto :goto_0

    :cond_6
    const/4 v1, 0x5

    goto :goto_0

    :sswitch_7
    const-string v0, "DXML"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_7

    goto :goto_0

    :cond_7
    const/4 v1, 0x4

    goto :goto_0

    :sswitch_8
    const-string v0, "DLTX"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_8

    goto :goto_0

    :cond_8
    const/4 v1, 0x3

    goto :goto_0

    :sswitch_9
    const-string v0, "MCM"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_9

    goto :goto_0

    :cond_9
    const/4 v1, 0x2

    goto :goto_0

    :sswitch_a
    const-string v0, "\u0418\u043d\u0442\u0435\u0440\u0444\u0435\u0439\u0441"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_a

    goto :goto_0

    :cond_a
    const/4 v1, 0x1

    goto :goto_0

    :sswitch_b
    const-string v0, "\u0410\u043d\u0438\u043c\u0430\u0446\u0438\u0438"

    invoke-virtual {p0, v0}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p0

    if-nez p0, :cond_b

    goto :goto_0

    :cond_b
    const/4 v1, 0x0

    :goto_0
    packed-switch v1, :pswitch_data_0

    const/4 p0, 0x0

    return-object p0

    .line 52
    :pswitch_0
    const-string p0, "cat_shaders"

    return-object p0

    .line 46
    :pswitch_1
    const-string p0, "cat_scripts"

    return-object p0

    .line 43
    :pswitch_2
    const-string p0, "cat_textures"

    return-object p0

    .line 48
    :pswitch_3
    const-string p0, "cat_texts"

    return-object p0

    .line 41
    :pswitch_4
    const-string p0, "cat_weapons"

    return-object p0

    .line 42
    :pswitch_5
    const-string p0, "cat_models"

    return-object p0

    .line 44
    :pswitch_6
    const-string p0, "cat_sounds"

    return-object p0

    .line 50
    :pswitch_7
    const-string p0, "cat_dxml"

    return-object p0

    .line 49
    :pswitch_8
    const-string p0, "cat_dltx"

    return-object p0

    .line 51
    :pswitch_9
    const-string p0, "cat_mcm"

    return-object p0

    .line 47
    :pswitch_a
    const-string p0, "cat_ui"

    return-object p0

    .line 45
    :pswitch_b
    const-string p0, "cat_anims"

    return-object p0

    nop

    :sswitch_data_0
    .sparse-switch
        -0x58db4ef9 -> :sswitch_b
        -0x1a7e2b7f -> :sswitch_a
        0x12977 -> :sswitch_9
        0x20110c -> :sswitch_8
        0x203d33 -> :sswitch_7
        0x1ec3892 -> :sswitch_6
        0x40eb5440 -> :sswitch_5
        0x44780972 -> :sswitch_4
        0x4aac7ca3 -> :sswitch_3
        0x518049e6 -> :sswitch_2
        0x6420383d -> :sswitch_1
        0x7e5877e3 -> :sswitch_0
    .end sparse-switch

    :pswitch_data_0
    .packed-switch 0x0
        :pswitch_b
        :pswitch_a
        :pswitch_9
        :pswitch_8
        :pswitch_7
        :pswitch_6
        :pswitch_5
        :pswitch_4
        :pswitch_3
        :pswitch_2
        :pswitch_1
        :pswitch_0
    .end packed-switch
.end method
