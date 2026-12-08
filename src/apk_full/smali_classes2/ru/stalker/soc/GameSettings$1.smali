.class synthetic Lru/stalker/soc/GameSettings$1;
.super Ljava/lang/Object;
.source "GameSettings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/soc/GameSettings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x1008
    name = null
.end annotation


# static fields
.field static final synthetic $SwitchMap$ru$stalker$soc$GameSettings$Kind:[I


# direct methods
.method static constructor <clinit>()V
    .locals 3

    .line 65
    invoke-static {}, Lru/stalker/soc/GameSettings$Kind;->values()[Lru/stalker/soc/GameSettings$Kind;

    move-result-object v0

    array-length v0, v0

    new-array v0, v0, [I

    sput-object v0, Lru/stalker/soc/GameSettings$1;->$SwitchMap$ru$stalker$soc$GameSettings$Kind:[I

    :try_start_0
    sget-object v1, Lru/stalker/soc/GameSettings$Kind;->TOGGLE:Lru/stalker/soc/GameSettings$Kind;

    invoke-virtual {v1}, Lru/stalker/soc/GameSettings$Kind;->ordinal()I

    move-result v1

    const/4 v2, 0x1

    aput v2, v0, v1
    :try_end_0
    .catch Ljava/lang/NoSuchFieldError; {:try_start_0 .. :try_end_0} :catch_0

    :catch_0
    :try_start_1
    sget-object v0, Lru/stalker/soc/GameSettings$1;->$SwitchMap$ru$stalker$soc$GameSettings$Kind:[I

    sget-object v1, Lru/stalker/soc/GameSettings$Kind;->CHOICE:Lru/stalker/soc/GameSettings$Kind;

    invoke-virtual {v1}, Lru/stalker/soc/GameSettings$Kind;->ordinal()I

    move-result v1

    const/4 v2, 0x2

    aput v2, v0, v1
    :try_end_1
    .catch Ljava/lang/NoSuchFieldError; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    return-void
.end method
