.class final enum Lru/stalker/anomaly/GameSettings$Kind;
.super Ljava/lang/Enum;
.source "GameSettings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/GameSettings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x4018
    name = "Kind"
.end annotation

.annotation system Ldalvik/annotation/Signature;
    value = {
        "Ljava/lang/Enum<",
        "Lru/stalker/anomaly/GameSettings$Kind;",
        ">;"
    }
.end annotation


# static fields
.field private static final synthetic $VALUES:[Lru/stalker/anomaly/GameSettings$Kind;

.field public static final enum CHOICE:Lru/stalker/anomaly/GameSettings$Kind;

.field public static final enum SLIDER:Lru/stalker/anomaly/GameSettings$Kind;

.field public static final enum TOGGLE:Lru/stalker/anomaly/GameSettings$Kind;


# direct methods
.method private static synthetic $values()[Lru/stalker/anomaly/GameSettings$Kind;
    .locals 3

    .line 37
    sget-object v0, Lru/stalker/anomaly/GameSettings$Kind;->TOGGLE:Lru/stalker/anomaly/GameSettings$Kind;

    sget-object v1, Lru/stalker/anomaly/GameSettings$Kind;->CHOICE:Lru/stalker/anomaly/GameSettings$Kind;

    sget-object v2, Lru/stalker/anomaly/GameSettings$Kind;->SLIDER:Lru/stalker/anomaly/GameSettings$Kind;

    filled-new-array {v0, v1, v2}, [Lru/stalker/anomaly/GameSettings$Kind;

    move-result-object v0

    return-object v0
.end method

.method static constructor <clinit>()V
    .locals 3

    .line 37
    new-instance v0, Lru/stalker/anomaly/GameSettings$Kind;

    const-string v1, "TOGGLE"

    const/4 v2, 0x0

    invoke-direct {v0, v1, v2}, Lru/stalker/anomaly/GameSettings$Kind;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lru/stalker/anomaly/GameSettings$Kind;->TOGGLE:Lru/stalker/anomaly/GameSettings$Kind;

    new-instance v0, Lru/stalker/anomaly/GameSettings$Kind;

    const-string v1, "CHOICE"

    const/4 v2, 0x1

    invoke-direct {v0, v1, v2}, Lru/stalker/anomaly/GameSettings$Kind;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lru/stalker/anomaly/GameSettings$Kind;->CHOICE:Lru/stalker/anomaly/GameSettings$Kind;

    new-instance v0, Lru/stalker/anomaly/GameSettings$Kind;

    const-string v1, "SLIDER"

    const/4 v2, 0x2

    invoke-direct {v0, v1, v2}, Lru/stalker/anomaly/GameSettings$Kind;-><init>(Ljava/lang/String;I)V

    sput-object v0, Lru/stalker/anomaly/GameSettings$Kind;->SLIDER:Lru/stalker/anomaly/GameSettings$Kind;

    invoke-static {}, Lru/stalker/anomaly/GameSettings$Kind;->$values()[Lru/stalker/anomaly/GameSettings$Kind;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/GameSettings$Kind;->$VALUES:[Lru/stalker/anomaly/GameSettings$Kind;

    return-void
.end method

.method private constructor <init>(Ljava/lang/String;I)V
    .locals 0
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "()V"
        }
    .end annotation

    .line 37
    invoke-direct {p0, p1, p2}, Ljava/lang/Enum;-><init>(Ljava/lang/String;I)V

    return-void
.end method

.method public static valueOf(Ljava/lang/String;)Lru/stalker/anomaly/GameSettings$Kind;
    .locals 1

    .line 37
    const-class v0, Lru/stalker/anomaly/GameSettings$Kind;

    invoke-static {v0, p0}, Ljava/lang/Enum;->valueOf(Ljava/lang/Class;Ljava/lang/String;)Ljava/lang/Enum;

    move-result-object p0

    check-cast p0, Lru/stalker/anomaly/GameSettings$Kind;

    return-object p0
.end method

.method public static values()[Lru/stalker/anomaly/GameSettings$Kind;
    .locals 1

    .line 37
    sget-object v0, Lru/stalker/anomaly/GameSettings$Kind;->$VALUES:[Lru/stalker/anomaly/GameSettings$Kind;

    invoke-virtual {v0}, [Lru/stalker/anomaly/GameSettings$Kind;->clone()Ljava/lang/Object;

    move-result-object v0

    check-cast v0, [Lru/stalker/anomaly/GameSettings$Kind;

    return-object v0
.end method
