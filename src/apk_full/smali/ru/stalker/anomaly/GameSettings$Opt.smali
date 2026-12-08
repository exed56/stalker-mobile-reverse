.class final Lru/stalker/anomaly/GameSettings$Opt;
.super Ljava/lang/Object;
.source "GameSettings.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/anomaly/GameSettings;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x18
    name = "Opt"
.end annotation


# instance fields
.field cheapWhenOn:Z

.field final cost:I

.field final def:Ljava/lang/String;

.field final hint:Ljava/lang/String;

.field invert:Z

.field final key:Ljava/lang/String;

.field final kind:Lru/stalker/anomaly/GameSettings$Kind;

.field final label:Ljava/lang/String;

.field max:F

.field min:F

.field names:[Ljava/lang/String;

.field final section:I

.field unit:Ljava/lang/String;

.field values:[Ljava/lang/String;


# direct methods
.method constructor <init>(Ljava/lang/String;ILru/stalker/anomaly/GameSettings$Kind;Ljava/lang/String;ILjava/lang/String;Ljava/lang/String;)V
    .locals 1

    .line 52
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    .line 49
    const-string v0, "%"

    iput-object v0, p0, Lru/stalker/anomaly/GameSettings$Opt;->unit:Ljava/lang/String;

    .line 53
    iput-object p1, p0, Lru/stalker/anomaly/GameSettings$Opt;->key:Ljava/lang/String;

    iput p2, p0, Lru/stalker/anomaly/GameSettings$Opt;->section:I

    iput-object p3, p0, Lru/stalker/anomaly/GameSettings$Opt;->kind:Lru/stalker/anomaly/GameSettings$Kind;

    iput-object p4, p0, Lru/stalker/anomaly/GameSettings$Opt;->def:Ljava/lang/String;

    iput p5, p0, Lru/stalker/anomaly/GameSettings$Opt;->cost:I

    .line 54
    iput-object p6, p0, Lru/stalker/anomaly/GameSettings$Opt;->label:Ljava/lang/String;

    iput-object p7, p0, Lru/stalker/anomaly/GameSettings$Opt;->hint:Ljava/lang/String;

    return-void
.end method


# virtual methods
.method cheapOn()Lru/stalker/anomaly/GameSettings$Opt;
    .locals 1

    const/4 v0, 0x1

    .line 61
    iput-boolean v0, p0, Lru/stalker/anomaly/GameSettings$Opt;->cheapWhenOn:Z

    return-object p0
.end method

.method choices([Ljava/lang/String;[Ljava/lang/String;)Lru/stalker/anomaly/GameSettings$Opt;
    .locals 0

    .line 57
    iput-object p1, p0, Lru/stalker/anomaly/GameSettings$Opt;->values:[Ljava/lang/String;

    iput-object p2, p0, Lru/stalker/anomaly/GameSettings$Opt;->names:[Ljava/lang/String;

    return-object p0
.end method

.method display(Ljava/lang/String;)Ljava/lang/String;
    .locals 3

    .line 98
    sget-object v0, Lru/stalker/anomaly/GameSettings$1;->$SwitchMap$ru$stalker$anomaly$GameSettings$Kind:[I

    iget-object v1, p0, Lru/stalker/anomaly/GameSettings$Opt;->kind:Lru/stalker/anomaly/GameSettings$Kind;

    invoke-virtual {v1}, Lru/stalker/anomaly/GameSettings$Kind;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x1

    if-eq v0, v1, :cond_4

    const/4 v1, 0x2

    if-eq v0, v1, :cond_2

    .line 102
    iget-object v0, p0, Lru/stalker/anomaly/GameSettings$Opt;->def:Ljava/lang/String;

    iget v1, p0, Lru/stalker/anomaly/GameSettings$Opt;->min:F

    invoke-static {v0, v1}, Lru/stalker/anomaly/GameSettings;->parse(Ljava/lang/String;F)F

    move-result v0

    invoke-static {p1, v0}, Lru/stalker/anomaly/GameSettings;->parse(Ljava/lang/String;F)F

    move-result v0

    .line 103
    iget-object v1, p0, Lru/stalker/anomaly/GameSettings$Opt;->unit:Ljava/lang/String;

    const-string v2, "\u00b0"

    invoke-virtual {v2, v1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_0

    invoke-static {v0}, Ljava/lang/Math;->round(F)I

    move-result p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    invoke-virtual {v0, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 104
    :cond_0
    const-string v1, "\u00d7"

    iget-object v2, p0, Lru/stalker/anomaly/GameSettings$Opt;->unit:Ljava/lang/String;

    invoke-virtual {v1, v2}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result v1

    if-eqz v1, :cond_1

    sget-object p1, Ljava/util/Locale;->US:Ljava/util/Locale;

    invoke-static {v0}, Ljava/lang/Float;->valueOf(F)Ljava/lang/Float;

    move-result-object v0

    filled-new-array {v0}, [Ljava/lang/Object;

    move-result-object v0

    const-string v1, "%.2f"

    invoke-static {p1, v1, v0}, Ljava/lang/String;->format(Ljava/util/Locale;Ljava/lang/String;[Ljava/lang/Object;)Ljava/lang/String;

    move-result-object p1

    const/16 v0, 0x2e

    const/16 v1, 0x2c

    invoke-virtual {p1, v0, v1}, Ljava/lang/String;->replace(CC)Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 105
    :cond_1
    invoke-virtual {p0, p1}, Lru/stalker/anomaly/GameSettings$Opt;->level(Ljava/lang/String;)F

    move-result p1

    const/high16 v0, 0x42c80000    # 100.0f

    mul-float/2addr p1, v0

    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    new-instance v0, Ljava/lang/StringBuilder;

    invoke-direct {v0}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string p1, "%"

    invoke-virtual {v0, p1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v0}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object p1

    return-object p1

    .line 100
    :cond_2
    invoke-virtual {p0, p1}, Lru/stalker/anomaly/GameSettings$Opt;->index(Ljava/lang/String;)I

    move-result v0

    if-gez v0, :cond_3

    return-object p1

    :cond_3
    iget-object p1, p0, Lru/stalker/anomaly/GameSettings$Opt;->names:[Ljava/lang/String;

    aget-object p1, p1, v0

    return-object p1

    .line 99
    :cond_4
    invoke-virtual {p0, p1}, Lru/stalker/anomaly/GameSettings$Opt;->level(Ljava/lang/String;)F

    move-result p1

    const/high16 v0, 0x3f000000    # 0.5f

    cmpl-float p1, p1, v0

    if-lez p1, :cond_5

    goto :goto_0

    :cond_5
    const/4 v1, 0x0

    :goto_0
    iget-boolean p1, p0, Lru/stalker/anomaly/GameSettings$Opt;->cheapWhenOn:Z

    if-eq v1, p1, :cond_6

    const-string p1, "\u0412\u043a\u043b"

    return-object p1

    :cond_6
    const-string p1, "\u0412\u044b\u043a\u043b"

    return-object p1
.end method

.method fromLevel(F)Ljava/lang/String;
    .locals 4

    .line 92
    iget-boolean v0, p0, Lru/stalker/anomaly/GameSettings$Opt;->invert:Z

    const/high16 v1, 0x3f800000    # 1.0f

    if-eqz v0, :cond_0

    sub-float p1, v1, p1

    .line 93
    :cond_0
    iget v0, p0, Lru/stalker/anomaly/GameSettings$Opt;->min:F

    iget v2, p0, Lru/stalker/anomaly/GameSettings$Opt;->max:F

    sub-float/2addr v2, v0

    const/4 v3, 0x0

    invoke-static {v1, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {v3, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    mul-float/2addr v2, p1

    add-float/2addr v0, v2

    invoke-static {v0}, Lru/stalker/anomaly/GameSettings;->fmt(F)Ljava/lang/String;

    move-result-object p1

    return-object p1
.end method

.method index(Ljava/lang/String;)I
    .locals 4

    .line 84
    iget-object v0, p0, Lru/stalker/anomaly/GameSettings$Opt;->values:[Ljava/lang/String;

    const/4 v1, -0x1

    if-eqz v0, :cond_3

    if-nez p1, :cond_0

    goto :goto_2

    :cond_0
    const/4 v0, 0x0

    .line 85
    :goto_0
    iget-object v2, p0, Lru/stalker/anomaly/GameSettings$Opt;->values:[Ljava/lang/String;

    array-length v3, v2

    if-ge v0, v3, :cond_3

    .line 86
    aget-object v2, v2, v0

    invoke-virtual {p1}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v3

    invoke-virtual {v2, v3}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v2

    if-nez v2, :cond_2

    iget-object v2, p0, Lru/stalker/anomaly/GameSettings$Opt;->values:[Ljava/lang/String;

    aget-object v2, v2, v0

    invoke-static {v2, p1}, Lru/stalker/anomaly/GameSettings;->sameNumber(Ljava/lang/String;Ljava/lang/String;)Z

    move-result v2

    if-eqz v2, :cond_1

    goto :goto_1

    :cond_1
    add-int/lit8 v0, v0, 0x1

    goto :goto_0

    :cond_2
    :goto_1
    return v0

    :cond_3
    :goto_2
    return v1
.end method

.method inverted()Lru/stalker/anomaly/GameSettings$Opt;
    .locals 1

    const/4 v0, 0x1

    .line 59
    iput-boolean v0, p0, Lru/stalker/anomaly/GameSettings$Opt;->invert:Z

    return-object p0
.end method

.method level(Ljava/lang/String;)F
    .locals 5

    .line 65
    sget-object v0, Lru/stalker/anomaly/GameSettings$1;->$SwitchMap$ru$stalker$anomaly$GameSettings$Kind:[I

    iget-object v1, p0, Lru/stalker/anomaly/GameSettings$Opt;->kind:Lru/stalker/anomaly/GameSettings$Kind;

    invoke-virtual {v1}, Lru/stalker/anomaly/GameSettings$Kind;->ordinal()I

    move-result v1

    aget v0, v0, v1

    const/4 v1, 0x0

    const/4 v2, 0x1

    const/high16 v3, 0x3f800000    # 1.0f

    if-eq v0, v2, :cond_4

    const/4 v4, 0x2

    if-eq v0, v4, :cond_1

    .line 75
    iget-object v0, p0, Lru/stalker/anomaly/GameSettings$Opt;->def:Ljava/lang/String;

    iget v2, p0, Lru/stalker/anomaly/GameSettings$Opt;->min:F

    invoke-static {v0, v2}, Lru/stalker/anomaly/GameSettings;->parse(Ljava/lang/String;F)F

    move-result v0

    invoke-static {p1, v0}, Lru/stalker/anomaly/GameSettings;->parse(Ljava/lang/String;F)F

    move-result p1

    .line 76
    iget v0, p0, Lru/stalker/anomaly/GameSettings$Opt;->min:F

    sub-float/2addr p1, v0

    iget v2, p0, Lru/stalker/anomaly/GameSettings$Opt;->max:F

    sub-float/2addr v2, v0

    div-float/2addr p1, v2

    .line 77
    invoke-static {v3, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    .line 78
    iget-boolean v0, p0, Lru/stalker/anomaly/GameSettings$Opt;->invert:Z

    if-eqz v0, :cond_0

    sub-float/2addr v3, p1

    return v3

    :cond_0
    return p1

    .line 71
    :cond_1
    invoke-virtual {p0, p1}, Lru/stalker/anomaly/GameSettings$Opt;->index(Ljava/lang/String;)I

    move-result p1

    .line 72
    iget-object v0, p0, Lru/stalker/anomaly/GameSettings$Opt;->values:[Ljava/lang/String;

    array-length v1, v0

    if-gt v1, v2, :cond_2

    return v3

    :cond_2
    if-gez p1, :cond_3

    const/high16 p1, 0x3f000000    # 0.5f

    return p1

    :cond_3
    int-to-float p1, p1

    array-length v0, v0

    sub-int/2addr v0, v2

    int-to-float v0, v0

    div-float/2addr p1, v0

    return p1

    .line 67
    :cond_4
    const-string v0, "on"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equalsIgnoreCase(Ljava/lang/String;)Z

    move-result v0

    if-nez v0, :cond_6

    const-string v0, "1"

    invoke-virtual {v0, p1}, Ljava/lang/String;->equals(Ljava/lang/Object;)Z

    move-result p1

    if-eqz p1, :cond_5

    goto :goto_0

    :cond_5
    const/4 v2, 0x0

    .line 68
    :cond_6
    :goto_0
    iget-boolean p1, p0, Lru/stalker/anomaly/GameSettings$Opt;->cheapWhenOn:Z

    if-eqz p1, :cond_8

    if-eqz v2, :cond_7

    return v1

    :cond_7
    return v3

    :cond_8
    if-eqz v2, :cond_9

    return v3

    :cond_9
    return v1
.end method

.method range(FF)Lru/stalker/anomaly/GameSettings$Opt;
    .locals 0

    .line 58
    iput p1, p0, Lru/stalker/anomaly/GameSettings$Opt;->min:F

    iput p2, p0, Lru/stalker/anomaly/GameSettings$Opt;->max:F

    return-object p0
.end method

.method unit(Ljava/lang/String;)Lru/stalker/anomaly/GameSettings$Opt;
    .locals 0

    .line 60
    iput-object p1, p0, Lru/stalker/anomaly/GameSettings$Opt;->unit:Ljava/lang/String;

    return-object p0
.end method
