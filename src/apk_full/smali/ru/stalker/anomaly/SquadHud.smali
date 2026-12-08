.class final Lru/stalker/anomaly/SquadHud;
.super Landroid/view/View;
.source "SquadHud.java"


# annotations
.annotation system Ldalvik/annotation/MemberClasses;
    value = {
        Lru/stalker/anomaly/SquadHud$Gate;,
        Lru/stalker/anomaly/SquadHud$Merc;
    }
.end annotation


# static fields
.field private static final AMBER:I = -0xd3eb2

.field private static final BLUE:I = -0x35900e

.field private static final CMD:[Ljava/lang/String;

.field private static final FACE_RES:[I

.field private static final GREEN:I = -0x8126a9

.field static final PREF:Ljava/lang/String; = "squad_hud"

.field static final PREF_MIN:Ljava/lang/String; = "squad_hud_min"

.field static final PREF_X:Ljava/lang/String; = "squad_hud_x"

.field static final PREF_Y:Ljava/lang/String; = "squad_hud_y"

.field private static final RED:I = -0x1aafc6

.field private static final TEAL:I = -0xad2738


# instance fields
.field private final barH:F

.field private final cardH:F

.field private cardW:F

.field private final chatRect:Landroid/graphics/RectF;

.field private chatUnread:I

.field private final cmdRect:[Landroid/graphics/RectF;

.field private collapsed:Z

.field private colsFit:I

.field private final d:F

.field private downAt:J

.field private downX:F

.field private downY:F

.field private dragging:Z

.field private final faces:[Landroid/graphics/Bitmap;

.field private final frame:Ljava/lang/Runnable;

.field private final gap:F

.field private final gate:Lru/stalker/anomaly/SquadHud$Gate;

.field private final gone:Ljava/util/Set;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Set<",
            "Ljava/lang/Integer;",
            ">;"
        }
    .end annotation
.end field

.field private final greyFaces:[Landroid/graphics/Bitmap;

.field private final h:Landroid/os/Handler;

.field private final head:Landroid/text/TextPaint;

.field private final headGap:F

.field private final headH:F

.field private final headRect:Landroid/graphics/RectF;

.field private lastCollapsed:Z

.field private lastCount:I

.field private lastFrame:J

.field private final longPress:Ljava/lang/Runnable;

.field private final mercs:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Lru/stalker/anomaly/SquadHud$Merc;",
            ">;"
        }
    .end annotation
.end field

.field private mode:I

.field private modeSeq:I

.field private final name:Landroid/text/TextPaint;

.field private onChat:Ljava/lang/Runnable;

.field private open:Z

.field private final pad:F

.field private final paint:Landroid/graphics/Paint;

.field private final path:Landroid/graphics/Path;

.field private final playerFaces:Ljava/util/Map;
    .annotation system Ldalvik/annotation/Signature;
        value = {
            "Ljava/util/Map<",
            "Ljava/lang/Integer;",
            "Landroid/graphics/Bitmap;",
            ">;"
        }
    .end annotation
.end field

.field private final poll:Ljava/lang/Runnable;

.field private posX:F

.field private posY:F

.field private final prefs:Landroid/content/SharedPreferences;

.field private pressAt:J

.field private pressChat:Z

.field private pressCmd:I

.field private pressHead:Z

.field private final rf:Landroid/graphics/RectF;

.field private sentAt:J

.field private sentCmd:I

.field private final small:Landroid/text/TextPaint;

.field private startPX:F

.field private startPY:F

.field private final tag:Landroid/text/TextPaint;

.field private targetBearing:I

.field private targetDist:I


# direct methods
.method static bridge synthetic -$$Nest$fgeth(Lru/stalker/anomaly/SquadHud;)Landroid/os/Handler;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/SquadHud;->h:Landroid/os/Handler;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetmercs(Lru/stalker/anomaly/SquadHud;)Ljava/util/Map;
    .locals 0

    iget-object p0, p0, Lru/stalker/anomaly/SquadHud;->mercs:Ljava/util/Map;

    return-object p0
.end method

.method static bridge synthetic -$$Nest$fgetopen(Lru/stalker/anomaly/SquadHud;)Z
    .locals 0

    iget-boolean p0, p0, Lru/stalker/anomaly/SquadHud;->open:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fgetpressHead(Lru/stalker/anomaly/SquadHud;)Z
    .locals 0

    iget-boolean p0, p0, Lru/stalker/anomaly/SquadHud;->pressHead:Z

    return p0
.end method

.method static bridge synthetic -$$Nest$fputdragging(Lru/stalker/anomaly/SquadHud;Z)V
    .locals 0

    iput-boolean p1, p0, Lru/stalker/anomaly/SquadHud;->dragging:Z

    return-void
.end method

.method static bridge synthetic -$$Nest$mupdate(Lru/stalker/anomaly/SquadHud;)V
    .locals 0

    invoke-direct {p0}, Lru/stalker/anomaly/SquadHud;->update()V

    return-void
.end method

.method static constructor <clinit>()V
    .locals 4

    const v0, 0x7f0100c5

    const v1, 0x7f0100c3

    const v2, 0x7f0100c4

    const v3, 0x7f0100c2

    .line 71
    filled-new-array {v2, v3, v0, v1}, [I

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/SquadHud;->FACE_RES:[I

    .line 99
    const-string v0, "\u041a\u041e \u041c\u041d\u0415"

    const-string v1, "\u0422\u0423\u0414\u0410"

    const-string v2, "\u0417\u0410 \u041c\u041d\u041e\u0419"

    const-string v3, "\u0421\u0422\u041e\u042f\u0422\u042c"

    filled-new-array {v2, v3, v0, v1}, [Ljava/lang/String;

    move-result-object v0

    sput-object v0, Lru/stalker/anomaly/SquadHud;->CMD:[Ljava/lang/String;

    return-void
.end method

.method constructor <init>(Landroid/content/Context;Lru/stalker/anomaly/SquadHud$Gate;)V
    .locals 10

    .line 128
    invoke-direct {p0, p1}, Landroid/view/View;-><init>(Landroid/content/Context;)V

    .line 75
    new-instance v0, Landroid/os/Handler;

    invoke-static {}, Landroid/os/Looper;->getMainLooper()Landroid/os/Looper;

    move-result-object v1

    invoke-direct {v0, v1}, Landroid/os/Handler;-><init>(Landroid/os/Looper;)V

    iput-object v0, p0, Lru/stalker/anomaly/SquadHud;->h:Landroid/os/Handler;

    .line 76
    new-instance v0, Ljava/util/LinkedHashMap;

    invoke-direct {v0}, Ljava/util/LinkedHashMap;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/SquadHud;->mercs:Ljava/util/Map;

    .line 78
    new-instance v0, Ljava/util/HashSet;

    invoke-direct {v0}, Ljava/util/HashSet;-><init>()V

    iput-object v0, p0, Lru/stalker/anomaly/SquadHud;->gone:Ljava/util/Set;

    .line 79
    new-instance v0, Landroid/graphics/Paint;

    const/4 v1, 0x3

    invoke-direct {v0, v1}, Landroid/graphics/Paint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    .line 80
    new-instance v0, Landroid/text/TextPaint;

    const/4 v2, 0x1

    invoke-direct {v0, v2}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v0, p0, Lru/stalker/anomaly/SquadHud;->name:Landroid/text/TextPaint;

    new-instance v3, Landroid/text/TextPaint;

    invoke-direct {v3, v2}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v3, p0, Lru/stalker/anomaly/SquadHud;->small:Landroid/text/TextPaint;

    new-instance v4, Landroid/text/TextPaint;

    invoke-direct {v4, v2}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v4, p0, Lru/stalker/anomaly/SquadHud;->head:Landroid/text/TextPaint;

    new-instance v5, Landroid/text/TextPaint;

    invoke-direct {v5, v2}, Landroid/text/TextPaint;-><init>(I)V

    iput-object v5, p0, Lru/stalker/anomaly/SquadHud;->tag:Landroid/text/TextPaint;

    .line 82
    new-instance v2, Landroid/graphics/RectF;

    invoke-direct {v2}, Landroid/graphics/RectF;-><init>()V

    iput-object v2, p0, Lru/stalker/anomaly/SquadHud;->rf:Landroid/graphics/RectF;

    .line 83
    new-instance v2, Landroid/graphics/Path;

    invoke-direct {v2}, Landroid/graphics/Path;-><init>()V

    iput-object v2, p0, Lru/stalker/anomaly/SquadHud;->path:Landroid/graphics/Path;

    const/4 v2, 0x4

    .line 84
    new-array v6, v2, [Landroid/graphics/Bitmap;

    iput-object v6, p0, Lru/stalker/anomaly/SquadHud;->faces:[Landroid/graphics/Bitmap;

    new-array v6, v2, [Landroid/graphics/Bitmap;

    iput-object v6, p0, Lru/stalker/anomaly/SquadHud;->greyFaces:[Landroid/graphics/Bitmap;

    .line 88
    iput v1, p0, Lru/stalker/anomaly/SquadHud;->colsFit:I

    const/4 v1, -0x1

    .line 92
    iput v1, p0, Lru/stalker/anomaly/SquadHud;->lastCount:I

    .line 94
    new-instance v6, Landroid/graphics/RectF;

    invoke-direct {v6}, Landroid/graphics/RectF;-><init>()V

    iput-object v6, p0, Lru/stalker/anomaly/SquadHud;->headRect:Landroid/graphics/RectF;

    new-instance v6, Landroid/graphics/RectF;

    invoke-direct {v6}, Landroid/graphics/RectF;-><init>()V

    iput-object v6, p0, Lru/stalker/anomaly/SquadHud;->chatRect:Landroid/graphics/RectF;

    .line 100
    new-instance v6, Landroid/graphics/RectF;

    invoke-direct {v6}, Landroid/graphics/RectF;-><init>()V

    new-instance v7, Landroid/graphics/RectF;

    invoke-direct {v7}, Landroid/graphics/RectF;-><init>()V

    new-instance v8, Landroid/graphics/RectF;

    invoke-direct {v8}, Landroid/graphics/RectF;-><init>()V

    new-instance v9, Landroid/graphics/RectF;

    invoke-direct {v9}, Landroid/graphics/RectF;-><init>()V

    filled-new-array {v6, v7, v8, v9}, [Landroid/graphics/RectF;

    move-result-object v6

    iput-object v6, p0, Lru/stalker/anomaly/SquadHud;->cmdRect:[Landroid/graphics/RectF;

    .line 102
    iput v1, p0, Lru/stalker/anomaly/SquadHud;->modeSeq:I

    iput v1, p0, Lru/stalker/anomaly/SquadHud;->targetDist:I

    iput v1, p0, Lru/stalker/anomaly/SquadHud;->pressCmd:I

    iput v1, p0, Lru/stalker/anomaly/SquadHud;->sentCmd:I

    const-wide/16 v6, -0x2710

    .line 103
    iput-wide v6, p0, Lru/stalker/anomaly/SquadHud;->sentAt:J

    .line 105
    new-instance v1, Lru/stalker/anomaly/SquadHud$1;

    invoke-direct {v1, p0}, Lru/stalker/anomaly/SquadHud$1;-><init>(Lru/stalker/anomaly/SquadHud;)V

    iput-object v1, p0, Lru/stalker/anomaly/SquadHud;->poll:Ljava/lang/Runnable;

    .line 112
    new-instance v1, Lru/stalker/anomaly/SquadHud$2;

    invoke-direct {v1, p0}, Lru/stalker/anomaly/SquadHud$2;-><init>(Lru/stalker/anomaly/SquadHud;)V

    iput-object v1, p0, Lru/stalker/anomaly/SquadHud;->frame:Ljava/lang/Runnable;

    .line 118
    new-instance v1, Lru/stalker/anomaly/SquadHud$3;

    invoke-direct {v1, p0}, Lru/stalker/anomaly/SquadHud$3;-><init>(Lru/stalker/anomaly/SquadHud;)V

    iput-object v1, p0, Lru/stalker/anomaly/SquadHud;->longPress:Ljava/lang/Runnable;

    .line 911
    new-instance v1, Ljava/util/HashMap;

    invoke-direct {v1}, Ljava/util/HashMap;-><init>()V

    iput-object v1, p0, Lru/stalker/anomaly/SquadHud;->playerFaces:Ljava/util/Map;

    .line 129
    iput-object p2, p0, Lru/stalker/anomaly/SquadHud;->gate:Lru/stalker/anomaly/SquadHud$Gate;

    .line 130
    const-string p2, "launcher_anomaly"

    invoke-virtual {p1, p2, v2}, Landroid/content/Context;->getSharedPreferences(Ljava/lang/String;I)Landroid/content/SharedPreferences;

    move-result-object p2

    iput-object p2, p0, Lru/stalker/anomaly/SquadHud;->prefs:Landroid/content/SharedPreferences;

    .line 131
    invoke-virtual {p0}, Lru/stalker/anomaly/SquadHud;->getResources()Landroid/content/res/Resources;

    move-result-object v1

    invoke-virtual {v1}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v1

    iget v1, v1, Landroid/util/DisplayMetrics;->density:F

    invoke-virtual {p0}, Lru/stalker/anomaly/SquadHud;->getContext()Landroid/content/Context;

    move-result-object v2

    invoke-static {v2}, Lru/stalker/anomaly/SocialApi;->plaqueScale(Landroid/content/Context;)F

    move-result v2

    mul-float/2addr v1, v2

    iput v1, p0, Lru/stalker/anomaly/SquadHud;->d:F

    const/high16 v2, 0x431c0000    # 156.0f

    mul-float/2addr v2, v1

    .line 132
    iput v2, p0, Lru/stalker/anomaly/SquadHud;->cardW:F

    const/high16 v2, 0x42400000    # 48.0f

    mul-float/2addr v2, v1

    .line 133
    iput v2, p0, Lru/stalker/anomaly/SquadHud;->cardH:F

    const/high16 v2, 0x40c00000    # 6.0f

    mul-float/2addr v2, v1

    .line 134
    iput v2, p0, Lru/stalker/anomaly/SquadHud;->gap:F

    const/high16 v2, 0x41a00000    # 20.0f

    mul-float/2addr v2, v1

    .line 135
    iput v2, p0, Lru/stalker/anomaly/SquadHud;->headH:F

    const/high16 v2, 0x40a00000    # 5.0f

    mul-float/2addr v2, v1

    .line 136
    iput v2, p0, Lru/stalker/anomaly/SquadHud;->headGap:F

    const/high16 v2, 0x40400000    # 3.0f

    mul-float/2addr v2, v1

    .line 137
    iput v2, p0, Lru/stalker/anomaly/SquadHud;->pad:F

    const/high16 v2, 0x41d00000    # 26.0f

    mul-float/2addr v1, v2

    .line 138
    iput v1, p0, Lru/stalker/anomaly/SquadHud;->barH:F

    .line 139
    const-string v1, "squad_hud_min"

    const/4 v2, 0x0

    invoke-interface {p2, v1, v2}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    iput-boolean v1, p0, Lru/stalker/anomaly/SquadHud;->collapsed:Z

    .line 140
    const-string v1, "squad_hud_x"

    const/high16 v2, 0x3f000000    # 0.5f

    invoke-interface {p2, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result v1

    iput v1, p0, Lru/stalker/anomaly/SquadHud;->posX:F

    .line 141
    const-string v1, "squad_hud_y"

    const v2, 0x3c75c28f    # 0.015f

    invoke-interface {p2, v1, v2}, Landroid/content/SharedPreferences;->getFloat(Ljava/lang/String;F)F

    move-result p2

    iput p2, p0, Lru/stalker/anomaly/SquadHud;->posY:F

    .line 142
    sget-object p2, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v0, p2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 143
    invoke-virtual {p0}, Lru/stalker/anomaly/SquadHud;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->scaledDensity:F

    const/high16 v1, 0x41480000    # 12.5f

    mul-float/2addr p2, v1

    invoke-virtual {v0, p2}, Landroid/text/TextPaint;->setTextSize(F)V

    const p2, -0x161d13

    .line 144
    invoke-virtual {v0, p2}, Landroid/text/TextPaint;->setColor(I)V

    .line 145
    sget-object p2, Lru/stalker/anomaly/SettingsWidgets;->COND_REG:Landroid/graphics/Typeface;

    invoke-virtual {v3, p2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 146
    invoke-virtual {p0}, Lru/stalker/anomaly/SquadHud;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->scaledDensity:F

    const/high16 v0, 0x41180000    # 9.5f

    mul-float/2addr p2, v0

    invoke-virtual {v3, p2}, Landroid/text/TextPaint;->setTextSize(F)V

    const p2, -0x72655f

    .line 147
    invoke-virtual {v3, p2}, Landroid/text/TextPaint;->setColor(I)V

    .line 148
    sget-object p2, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v4, p2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 149
    invoke-virtual {p0}, Lru/stalker/anomaly/SquadHud;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->scaledDensity:F

    const/high16 v1, 0x41280000    # 10.5f

    mul-float/2addr p2, v1

    invoke-virtual {v4, p2}, Landroid/text/TextPaint;->setTextSize(F)V

    const p2, 0x3e6147ae    # 0.22f

    .line 150
    invoke-virtual {v4, p2}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    .line 151
    sget-object p2, Lru/stalker/anomaly/SettingsWidgets;->COND:Landroid/graphics/Typeface;

    invoke-virtual {v5, p2}, Landroid/text/TextPaint;->setTypeface(Landroid/graphics/Typeface;)Landroid/graphics/Typeface;

    .line 152
    invoke-virtual {p0}, Lru/stalker/anomaly/SquadHud;->getResources()Landroid/content/res/Resources;

    move-result-object p2

    invoke-virtual {p2}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object p2

    iget p2, p2, Landroid/util/DisplayMetrics;->scaledDensity:F

    mul-float/2addr p2, v0

    invoke-virtual {v5, p2}, Landroid/text/TextPaint;->setTextSize(F)V

    const p2, 0x3da3d70a    # 0.08f

    .line 153
    invoke-virtual {v5, p2}, Landroid/text/TextPaint;->setLetterSpacing(F)V

    const/16 p2, 0x8

    .line 154
    invoke-virtual {p0, p2}, Lru/stalker/anomaly/SquadHud;->setVisibility(I)V

    .line 155
    invoke-direct {p0, p1}, Lru/stalker/anomaly/SquadHud;->loadFaces(Landroid/content/Context;)V

    return-void
.end method

.method private anyCombat()Z
    .locals 3

    .line 459
    iget-object v0, p0, Lru/stalker/anomaly/SquadHud;->mercs:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/anomaly/SquadHud$Merc;

    iget-boolean v2, v1, Lru/stalker/anomaly/SquadHud$Merc;->dead:Z

    if-nez v2, :cond_0

    iget v1, v1, Lru/stalker/anomaly/SquadHud$Merc;->flags:I

    and-int/lit8 v1, v1, 0x2

    if-eqz v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method private barSpace()F
    .locals 2

    .line 292
    invoke-direct {p0}, Lru/stalker/anomaly/SquadHud;->hasMercs()Z

    move-result v0

    if-eqz v0, :cond_0

    iget v0, p0, Lru/stalker/anomaly/SquadHud;->barH:F

    iget v1, p0, Lru/stalker/anomaly/SquadHud;->headGap:F

    add-float/2addr v0, v1

    return v0

    :cond_0
    const/4 v0, 0x0

    return v0
.end method

.method private chatShown()Z
    .locals 3

    .line 328
    iget-object v0, p0, Lru/stalker/anomaly/SquadHud;->onChat:Ljava/lang/Runnable;

    const/4 v1, 0x0

    if-nez v0, :cond_0

    return v1

    .line 329
    :cond_0
    iget-object v0, p0, Lru/stalker/anomaly/SquadHud;->mercs:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_1
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_2

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Lru/stalker/anomaly/SquadHud$Merc;

    iget-boolean v2, v2, Lru/stalker/anomaly/SquadHud$Merc;->player:Z

    if-eqz v2, :cond_1

    const/4 v0, 0x1

    return v0

    :cond_2
    return v1
.end method

.method private cols()I
    .locals 2

    .line 294
    iget v0, p0, Lru/stalker/anomaly/SquadHud;->colsFit:I

    iget-object v1, p0, Lru/stalker/anomaly/SquadHud;->mercs:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    invoke-static {v0, v1}, Ljava/lang/Math;->min(II)I

    move-result v0

    const/4 v1, 0x1

    invoke-static {v1, v0}, Ljava/lang/Math;->max(II)I

    move-result v0

    return v0
.end method

.method private command(I)V
    .locals 2

    .line 798
    invoke-static {p1}, Lru/stalker/anomaly/GameActivity;->mercCommand(I)V

    .line 799
    iput p1, p0, Lru/stalker/anomaly/SquadHud;->mode:I

    .line 800
    iput p1, p0, Lru/stalker/anomaly/SquadHud;->sentCmd:I

    .line 801
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lru/stalker/anomaly/SquadHud;->sentAt:J

    const/4 p1, 0x1

    .line 802
    invoke-virtual {p0, p1}, Lru/stalker/anomaly/SquadHud;->performHapticFeedback(I)Z

    .line 803
    invoke-virtual {p0}, Lru/stalker/anomaly/SquadHud;->invalidate()V

    return-void
.end method

.method private drawBar(Landroid/graphics/Canvas;FFFJ)V
    .locals 30

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v7, p3

    move-wide/from16 v8, p5

    .line 807
    iget v2, v0, Lru/stalker/anomaly/SquadHud;->d:F

    const/high16 v10, 0x40a00000    # 5.0f

    mul-float v11, v2, v10

    const/high16 v2, 0x40400000    # 3.0f

    mul-float/2addr v2, v11

    sub-float v2, p4, v2

    const/high16 v3, 0x40800000    # 4.0f

    div-float v12, v2, v3

    iget v2, v0, Lru/stalker/anomaly/SquadHud;->barH:F

    const/high16 v13, 0x40000000    # 2.0f

    div-float v14, v2, v13

    long-to-double v2, v8

    const-wide v4, 0x408f400000000000L    # 1000.0

    div-double/2addr v2, v4

    const-wide v4, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v2, v4

    const-wide/high16 v4, 0x4008000000000000L    # 3.0

    mul-double/2addr v2, v4

    .line 808
    invoke-static {v2, v3}, Ljava/lang/Math;->sin(D)D

    move-result-wide v2

    double-to-float v2, v2

    const/high16 v15, 0x3f000000    # 0.5f

    mul-float/2addr v2, v15

    add-float v16, v2, v15

    const/16 v17, 0x0

    move/from16 v2, v17

    :goto_0
    const/4 v3, 0x4

    if-ge v2, v3, :cond_10

    int-to-float v3, v2

    add-float v4, v12, v11

    mul-float/2addr v3, v4

    add-float v3, p2, v3

    .line 811
    iget-object v4, v0, Lru/stalker/anomaly/SquadHud;->cmdRect:[Landroid/graphics/RectF;

    aget-object v4, v4, v2

    add-float v5, v3, v12

    .line 812
    iget v6, v0, Lru/stalker/anomaly/SquadHud;->barH:F

    add-float/2addr v6, v7

    invoke-virtual {v4, v3, v7, v5, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 813
    iget v3, v0, Lru/stalker/anomaly/SquadHud;->mode:I

    const/4 v5, 0x1

    if-ne v3, v2, :cond_0

    move v3, v5

    goto :goto_1

    :cond_0
    move/from16 v3, v17

    .line 814
    :goto_1
    iget v6, v0, Lru/stalker/anomaly/SquadHud;->pressCmd:I

    if-ne v6, v2, :cond_1

    goto :goto_2

    :cond_1
    move/from16 v5, v17

    .line 815
    :goto_2
    iget v6, v0, Lru/stalker/anomaly/SquadHud;->sentCmd:I

    const/16 v18, 0x0

    move/from16 v19, v10

    move/from16 v20, v11

    if-ne v6, v2, :cond_2

    iget-wide v10, v0, Lru/stalker/anomaly/SquadHud;->sentAt:J

    sub-long v21, v8, v10

    const-wide/16 v23, 0x258

    cmp-long v6, v21, v23

    if-gez v6, :cond_2

    sub-long v10, v8, v10

    long-to-float v6, v10

    const/high16 v10, 0x44160000    # 600.0f

    div-float/2addr v6, v10

    const/high16 v10, 0x3f800000    # 1.0f

    sub-float/2addr v10, v6

    goto :goto_3

    :cond_2
    move/from16 v10, v18

    .line 816
    :goto_3
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    if-eqz v5, :cond_3

    .line 817
    invoke-virtual {v4}, Landroid/graphics/RectF;->centerX()F

    move-result v6

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v11

    move/from16 p4, v13

    const v13, 0x3f70a3d7    # 0.94f

    invoke-virtual {v1, v13, v13, v6, v11}, Landroid/graphics/Canvas;->scale(FFFF)V

    goto :goto_4

    :cond_3
    move/from16 p4, v13

    .line 818
    :goto_4
    iget-object v6, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    sget-object v11, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v6, v11}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 819
    iget-object v6, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    const/4 v11, -0x1

    invoke-virtual {v6, v11}, Landroid/graphics/Paint;->setColor(I)V

    const/16 v6, -0x1960

    const v13, -0x1361a2

    if-eqz v3, :cond_5

    move/from16 v21, v15

    const/4 v15, 0x2

    if-ne v2, v15, :cond_4

    mul-float v15, v16, v21

    .line 821
    invoke-static {v13, v6, v15}, Lru/stalker/anomaly/SettingsWidgets;->mix(IIF)I

    move-result v15

    move/from16 v27, v15

    goto :goto_5

    :cond_4
    move/from16 v27, v13

    .line 822
    :goto_5
    iget-object v15, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    new-instance v22, Landroid/graphics/LinearGradient;

    iget v13, v4, Landroid/graphics/RectF;->top:F

    iget v6, v4, Landroid/graphics/RectF;->bottom:F

    const v28, -0x376fe2

    sget-object v29, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v23, 0x0

    const/16 v25, 0x0

    move/from16 v26, v6

    move/from16 v24, v13

    invoke-direct/range {v22 .. v29}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v6, v22

    invoke-virtual {v15, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto :goto_7

    :cond_5
    move/from16 v21, v15

    .line 824
    iget-object v6, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    new-instance v22, Landroid/graphics/LinearGradient;

    iget v13, v4, Landroid/graphics/RectF;->top:F

    iget v15, v4, Landroid/graphics/RectF;->bottom:F

    if-eqz v5, :cond_6

    const v23, -0xfd5dbec

    goto :goto_6

    :cond_6
    const v23, -0x1fe5e8ee

    :goto_6
    move/from16 v27, v23

    const v28, -0x1ff3f4f8

    sget-object v29, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v23, 0x0

    const/16 v25, 0x0

    move/from16 v24, v13

    move/from16 v26, v15

    invoke-direct/range {v22 .. v29}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v13, v22

    invoke-virtual {v6, v13}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 826
    :goto_7
    iget-object v6, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v14, v14, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 827
    iget-object v6, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    const/4 v13, 0x0

    invoke-virtual {v6, v13}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    cmpl-float v6, v10, v18

    if-lez v6, :cond_7

    .line 829
    iget-object v6, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    const v13, 0x3ee66666    # 0.45f

    mul-float/2addr v10, v13

    invoke-static {v11, v10}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v10

    invoke-virtual {v6, v10}, Landroid/graphics/Paint;->setColor(I)V

    .line 830
    iget-object v6, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v14, v14, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 832
    :cond_7
    iget-object v6, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    sget-object v10, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v6, v10}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 833
    iget-object v6, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    iget v10, v0, Lru/stalker/anomaly/SquadHud;->d:F

    invoke-virtual {v6, v10}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 834
    iget-object v6, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    if-eqz v3, :cond_8

    const v5, 0x3f666666    # 0.9f

    const/16 v10, -0x1960

    :goto_8
    invoke-static {v10, v5}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v5

    goto :goto_a

    :cond_8
    if-eqz v5, :cond_9

    const v5, 0x3f733333    # 0.95f

    goto :goto_9

    :cond_9
    move/from16 v5, v21

    :goto_9
    const v10, -0x267fc9

    goto :goto_8

    :goto_a
    invoke-virtual {v6, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 835
    iget-object v5, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v4, v14, v14, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 836
    iget-object v5, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 837
    sget-object v5, Lru/stalker/anomaly/SquadHud;->CMD:[Ljava/lang/String;

    aget-object v5, v5, v2

    const/4 v6, 0x3

    if-ne v2, v6, :cond_a

    if-eqz v3, :cond_a

    .line 838
    iget v6, v0, Lru/stalker/anomaly/SquadHud;->targetDist:I

    if-ltz v6, :cond_a

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v10, "\u0422\u0423\u0414\u0410 \u00b7 "

    invoke-direct {v5, v10}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v6, " \u043c"

    invoke-virtual {v5, v6}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v5

    :cond_a
    move-object v10, v5

    .line 839
    iget-object v5, v0, Lru/stalker/anomaly/SquadHud;->tag:Landroid/text/TextPaint;

    const v6, -0xe5e5ec

    if-eqz v3, :cond_b

    move v11, v6

    goto :goto_b

    :cond_b
    const v11, -0x161d13

    :goto_b
    invoke-virtual {v5, v11}, Landroid/text/TextPaint;->setColor(I)V

    const/high16 v5, 0x41300000    # 11.0f

    .line 840
    iget v11, v0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float/2addr v11, v5

    iget-object v5, v0, Lru/stalker/anomaly/SquadHud;->tag:Landroid/text/TextPaint;

    invoke-virtual {v5, v10}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v5

    iget v13, v0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float v15, v13, v19

    add-float/2addr v15, v11

    add-float/2addr v15, v5

    const/high16 v22, 0x41000000    # 8.0f

    mul-float v13, v13, v22

    sub-float v13, v12, v13

    cmpl-float v13, v15, v13

    if-lez v13, :cond_c

    move/from16 v11, v18

    goto :goto_c

    :cond_c
    move v5, v15

    .line 845
    :goto_c
    invoke-virtual {v4}, Landroid/graphics/RectF;->centerX()F

    move-result v13

    div-float v5, v5, p4

    sub-float/2addr v13, v5

    invoke-virtual {v4}, Landroid/graphics/RectF;->centerY()F

    move-result v4

    cmpl-float v15, v11, v18

    if-lez v15, :cond_e

    div-float v5, v11, p4

    add-float/2addr v5, v13

    if-eqz v3, :cond_d

    goto :goto_d

    :cond_d
    const v6, -0x1361a2

    :goto_d
    move v3, v5

    move v5, v11

    .line 846
    invoke-direct/range {v0 .. v6}, Lru/stalker/anomaly/SquadHud;->icon(Landroid/graphics/Canvas;IFFFI)V

    goto :goto_e

    :cond_e
    move v5, v11

    .line 847
    :goto_e
    invoke-static {v10}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    if-lez v15, :cond_f

    iget v6, v0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float v6, v6, v19

    add-float v18, v5, v6

    :cond_f
    add-float v13, v13, v18

    iget-object v5, v0, Lru/stalker/anomaly/SquadHud;->tag:Landroid/text/TextPaint;

    invoke-virtual {v5}, Landroid/text/TextPaint;->descent()F

    move-result v5

    iget-object v6, v0, Lru/stalker/anomaly/SquadHud;->tag:Landroid/text/TextPaint;

    invoke-virtual {v6}, Landroid/text/TextPaint;->ascent()F

    move-result v6

    add-float/2addr v5, v6

    div-float v5, v5, p4

    sub-float/2addr v4, v5

    iget-object v5, v0, Lru/stalker/anomaly/SquadHud;->tag:Landroid/text/TextPaint;

    invoke-virtual {v1, v3, v13, v4, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 848
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    add-int/lit8 v2, v2, 0x1

    move/from16 v13, p4

    move/from16 v10, v19

    move/from16 v11, v20

    move/from16 v15, v21

    goto/16 :goto_0

    :cond_10
    return-void
.end method

.method private drawCard(Landroid/graphics/Canvas;Lru/stalker/anomaly/SquadHud$Merc;FFJ)V
    .locals 48

    move-object/from16 v0, p0

    move-object/from16 v9, p2

    move/from16 v10, p3

    move/from16 v11, p4

    move-wide/from16 v12, p5

    .line 616
    iget v14, v0, Lru/stalker/anomaly/SquadHud;->cardW:F

    iget v15, v0, Lru/stalker/anomaly/SquadHud;->cardH:F

    iget v1, v0, Lru/stalker/anomaly/SquadHud;->d:F

    const/high16 v16, 0x41100000    # 9.0f

    mul-float v7, v1, v16

    .line 617
    iget-wide v1, v9, Lru/stalker/anomaly/SquadHud$Merc;->bornAt:J

    sub-long v1, v12, v1

    long-to-float v1, v1

    const/high16 v2, 0x43c80000    # 400.0f

    div-float/2addr v1, v2

    const/high16 v8, 0x3f800000    # 1.0f

    invoke-static {v8, v1}, Ljava/lang/Math;->min(FF)F

    move-result v17

    .line 619
    iget-boolean v1, v9, Lru/stalker/anomaly/SquadHud$Merc;->dead:Z

    const/4 v2, 0x0

    if-eqz v1, :cond_0

    iget-wide v3, v9, Lru/stalker/anomaly/SquadHud$Merc;->deadAt:J

    sub-long v3, v12, v3

    const-wide/16 v5, 0x1770

    sub-long/2addr v5, v3

    long-to-float v1, v5

    const/high16 v3, 0x44960000    # 1200.0f

    div-float/2addr v1, v3

    invoke-static {v8, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    goto :goto_0

    :cond_0
    move v1, v8

    :goto_0
    mul-float v1, v1, v17

    const v3, 0x3f7eb852    # 0.995f

    cmpg-float v3, v1, v3

    const/high16 v18, 0x41200000    # 10.0f

    const/high16 v19, 0x40800000    # 4.0f

    const/high16 v20, 0x40000000    # 2.0f

    if-gez v3, :cond_1

    .line 621
    iget v3, v0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float v4, v3, v20

    sub-float v4, v10, v4

    mul-float v5, v3, v18

    sub-float v5, v11, v5

    add-float v6, v10, v14

    mul-float v21, v3, v19

    add-float v6, v6, v21

    add-float v21, v11, v15

    mul-float v3, v3, v19

    add-float v21, v21, v3

    const/high16 v3, 0x437f0000    # 255.0f

    mul-float/2addr v1, v3

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result v1

    move v3, v5

    move/from16 v22, v14

    move/from16 v5, v21

    move v14, v2

    move v2, v4

    move v4, v6

    move v6, v1

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->saveLayerAlpha(FFFFI)I

    move-result v2

    goto :goto_1

    :cond_1
    move-object/from16 v1, p1

    move/from16 v22, v14

    move v14, v2

    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    move-result v2

    :goto_1
    sub-float v3, v8, v17

    const/high16 v4, -0x3f000000    # -8.0f

    mul-float/2addr v3, v4

    .line 622
    iget v4, v0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float/2addr v3, v4

    invoke-virtual {v1, v14, v3}, Landroid/graphics/Canvas;->translate(FF)V

    .line 623
    iget-boolean v3, v9, Lru/stalker/anomaly/SquadHud$Merc;->dead:Z

    const/16 v17, 0x1

    if-nez v3, :cond_2

    iget v3, v9, Lru/stalker/anomaly/SquadHud$Merc;->flags:I

    and-int/lit8 v3, v3, 0x2

    if-eqz v3, :cond_2

    move/from16 v21, v17

    goto :goto_2

    :cond_2
    const/16 v21, 0x0

    .line 624
    :goto_2
    iget v3, v9, Lru/stalker/anomaly/SquadHud$Merc;->flags:I

    and-int/lit8 v3, v3, 0x8

    if-eqz v3, :cond_3

    move/from16 v23, v17

    goto :goto_3

    :cond_3
    const/16 v23, 0x0

    .line 625
    :goto_3
    iget-boolean v3, v9, Lru/stalker/anomaly/SquadHud$Merc;->dead:Z

    if-nez v3, :cond_4

    iget v3, v9, Lru/stalker/anomaly/SquadHud$Merc;->hp:F

    const v5, 0x3e99999a    # 0.3f

    cmpg-float v3, v3, v5

    if-gez v3, :cond_4

    move/from16 v24, v17

    goto :goto_4

    :cond_4
    const/16 v24, 0x0

    :goto_4
    long-to-double v5, v12

    const-wide v25, 0x408f400000000000L    # 1000.0

    div-double v5, v5, v25

    const-wide v25, 0x400921fb54442d18L    # Math.PI

    mul-double v5, v5, v25

    if-eqz v24, :cond_5

    const-wide/high16 v25, 0x4010000000000000L    # 4.0

    goto :goto_5

    :cond_5
    const-wide v25, 0x4003333333333333L    # 2.4

    :goto_5
    mul-double v5, v5, v25

    .line 626
    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    double-to-float v3, v5

    const/high16 v25, 0x3f000000    # 0.5f

    mul-float v3, v3, v25

    add-float v26, v3, v25

    .line 627
    iget-wide v5, v9, Lru/stalker/anomaly/SquadHud$Merc;->hitAt:J

    sub-long v5, v12, v5

    const-wide/16 v27, 0x1f4

    cmp-long v3, v5, v27

    if-gez v3, :cond_6

    iget-wide v5, v9, Lru/stalker/anomaly/SquadHud$Merc;->hitAt:J

    sub-long v5, v12, v5

    long-to-float v3, v5

    const/high16 v5, 0x43fa0000    # 500.0f

    div-float/2addr v3, v5

    sub-float v3, v8, v3

    move/from16 v27, v3

    goto :goto_6

    :cond_6
    move/from16 v27, v14

    :goto_6
    cmpl-float v28, v27, v14

    if-lez v28, :cond_7

    .line 628
    iget-wide v5, v9, Lru/stalker/anomaly/SquadHud$Merc;->hitAt:J

    sub-long v5, v12, v5

    long-to-double v5, v5

    const-wide/high16 v29, 0x4032000000000000L    # 18.0

    div-double v5, v5, v29

    invoke-static {v5, v6}, Ljava/lang/Math;->sin(D)D

    move-result-wide v5

    double-to-float v3, v5

    const v5, 0x400ccccd    # 2.2f

    mul-float/2addr v3, v5

    iget v5, v0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float/2addr v3, v5

    mul-float v3, v3, v27

    goto :goto_7

    :cond_7
    move v3, v14

    .line 629
    :goto_7
    invoke-virtual {v1, v3, v14}, Landroid/graphics/Canvas;->translate(FF)V

    .line 630
    iget-boolean v3, v9, Lru/stalker/anomaly/SquadHud$Merc;->dead:Z

    const v29, -0x959fa8

    if-eqz v3, :cond_8

    move/from16 v3, v29

    goto :goto_8

    :cond_8
    iget v3, v9, Lru/stalker/anomaly/SquadHud$Merc;->shown:F

    invoke-static {v3}, Lru/stalker/anomaly/SquadHud;->hpColor(F)I

    move-result v3

    .line 633
    :goto_8
    iget-object v5, v0, Lru/stalker/anomaly/SquadHud;->rf:Landroid/graphics/RectF;

    add-float v6, v10, v22

    add-float v14, v11, v15

    invoke-virtual {v5, v10, v11, v6, v14}, Landroid/graphics/RectF;->set(FFFF)V

    .line 634
    iget-object v5, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v5, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 635
    iget-object v4, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    const/high16 v5, 0x66000000

    invoke-virtual {v4, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 636
    iget v4, v0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float v5, v4, v25

    add-float/2addr v5, v10

    const/high16 v32, 0x3fc00000    # 1.5f

    mul-float v33, v4, v32

    add-float v33, v11, v33

    mul-float v34, v4, v25

    add-float v34, v6, v34

    mul-float v4, v4, v32

    add-float/2addr v4, v14

    move/from16 v35, v8

    iget-object v8, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    move/from16 v36, v6

    move v6, v7

    move/from16 v37, v2

    move v10, v3

    move v2, v5

    move/from16 v3, v33

    move/from16 v11, v35

    move v5, v4

    move/from16 v4, v34

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 637
    iget-object v1, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    const/4 v2, -0x1

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    .line 638
    iget-object v1, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    move-object v3, v1

    new-instance v1, Landroid/graphics/LinearGradient;

    iget-boolean v4, v9, Lru/stalker/anomaly/SquadHud$Merc;->dead:Z

    if-eqz v4, :cond_9

    const v4, -0x1feaecee

    goto :goto_9

    :cond_9
    const v4, -0x1de3e6ec

    :goto_9
    const v7, -0x1df4f5f8

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move v5, v2

    const/4 v2, 0x0

    move/from16 v33, v6

    move v6, v4

    const/4 v4, 0x0

    move-object v12, v3

    move v13, v5

    move/from16 v35, v11

    move v5, v14

    move/from16 v11, v33

    move-object/from16 v14, p1

    move/from16 v3, p4

    invoke-direct/range {v1 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    move/from16 v33, v5

    invoke-virtual {v12, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 639
    iget-object v1, v0, Lru/stalker/anomaly/SquadHud;->rf:Landroid/graphics/RectF;

    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    invoke-virtual {v14, v1, v11, v11, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 640
    iget-object v12, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    new-instance v1, Landroid/graphics/LinearGradient;

    const v2, 0x3f0ccccd    # 0.55f

    mul-float v2, v2, v22

    add-float v4, p3, v2

    const v2, 0x3e4ccccd    # 0.2f

    invoke-static {v10, v2}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v6

    const/4 v2, 0x0

    invoke-static {v10, v2}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v7

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/4 v3, 0x0

    const/4 v5, 0x0

    move/from16 v2, p3

    invoke-direct/range {v1 .. v8}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    invoke-virtual {v12, v1}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 641
    iget-object v1, v0, Lru/stalker/anomaly/SquadHud;->rf:Landroid/graphics/RectF;

    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    invoke-virtual {v14, v1, v11, v11, v2}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 642
    iget-object v1, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    const/4 v12, 0x0

    invoke-virtual {v1, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const v1, -0x1aafc6

    if-lez v28, :cond_a

    .line 644
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    const v3, 0x3ed70a3d    # 0.42f

    mul-float v3, v3, v27

    invoke-static {v1, v3}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 645
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->rf:Landroid/graphics/RectF;

    iget-object v3, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    invoke-virtual {v14, v2, v11, v11, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 647
    :cond_a
    iget-wide v2, v9, Lru/stalker/anomaly/SquadHud$Merc;->healAt:J

    sub-long v2, p5, v2

    const-wide/16 v4, 0x384

    cmp-long v2, v2, v4

    if-gez v2, :cond_b

    iget-wide v2, v9, Lru/stalker/anomaly/SquadHud$Merc;->healAt:J

    sub-long v2, p5, v2

    long-to-float v2, v2

    const/high16 v3, 0x44610000    # 900.0f

    div-float/2addr v2, v3

    sub-float v2, v35, v2

    goto :goto_a

    :cond_b
    const/4 v2, 0x0

    :goto_a
    const/16 v30, 0x0

    cmpl-float v3, v2, v30

    if-lez v3, :cond_c

    .line 649
    iget-object v3, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    invoke-virtual {v3, v13}, Landroid/graphics/Paint;->setColor(I)V

    .line 650
    iget-object v3, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    new-instance v38, Landroid/graphics/RadialGradient;

    const/high16 v4, 0x41c80000    # 25.0f

    iget v5, v0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float/2addr v5, v4

    add-float v39, p3, v5

    div-float v4, v15, v20

    add-float v40, p4, v4

    const v4, 0x3f4ccccd    # 0.8f

    mul-float v41, v22, v4

    const v4, 0x3eb33333    # 0.35f

    mul-float/2addr v2, v4

    const v4, -0x8126a9

    invoke-static {v4, v2}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v2

    const/4 v4, 0x0

    filled-new-array {v2, v4}, [I

    move-result-object v42

    const/16 v43, 0x0

    sget-object v44, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct/range {v38 .. v44}, Landroid/graphics/RadialGradient;-><init>(FFF[I[FLandroid/graphics/Shader$TileMode;)V

    move-object/from16 v2, v38

    invoke-virtual {v3, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 652
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->rf:Landroid/graphics/RectF;

    iget-object v3, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    invoke-virtual {v14, v2, v11, v11, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 653
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    invoke-virtual {v2, v12}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto :goto_b

    :cond_c
    const/4 v4, 0x0

    .line 655
    :goto_b
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    iget-boolean v3, v9, Lru/stalker/anomaly/SquadHud$Merc;->dead:Z

    if-eqz v3, :cond_d

    move/from16 v3, v25

    goto :goto_c

    :cond_d
    const v3, 0x3f666666    # 0.9f

    :goto_c
    invoke-static {v10, v3}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 656
    iget v2, v0, Lru/stalker/anomaly/SquadHud;->d:F

    const/high16 v22, 0x40c00000    # 6.0f

    mul-float v3, v2, v22

    add-float v3, p4, v3

    const/high16 v5, 0x40400000    # 3.0f

    mul-float/2addr v5, v2

    add-float v5, p3, v5

    mul-float v6, v2, v22

    sub-float v6, v33, v6

    move/from16 v31, v4

    move v4, v5

    move v5, v6

    mul-float v6, v2, v32

    mul-float v7, v2, v32

    iget-object v8, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    move-object v2, v14

    move v14, v1

    move-object v1, v2

    move/from16 v2, p3

    invoke-virtual/range {v1 .. v8}, Landroid/graphics/Canvas;->drawRoundRect(FFFFFFLandroid/graphics/Paint;)V

    .line 659
    iget v2, v0, Lru/stalker/anomaly/SquadHud;->d:F

    const/high16 v3, 0x41880000    # 17.0f

    mul-float v7, v2, v3

    mul-float v2, v2, v16

    add-float v2, p3, v2

    add-float v8, v2, v7

    div-float v15, v15, v20

    add-float v15, p4, v15

    .line 660
    iget-boolean v2, v9, Lru/stalker/anomaly/SquadHud$Merc;->player:Z

    if-eqz v2, :cond_e

    invoke-direct {v0, v9}, Lru/stalker/anomaly/SquadHud;->playerFace(Lru/stalker/anomaly/SquadHud$Merc;)Landroid/graphics/Bitmap;

    move-result-object v2

    goto :goto_e

    :cond_e
    iget-boolean v2, v9, Lru/stalker/anomaly/SquadHud$Merc;->dead:Z

    if-eqz v2, :cond_f

    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->greyFaces:[Landroid/graphics/Bitmap;

    goto :goto_d

    :cond_f
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->faces:[Landroid/graphics/Bitmap;

    :goto_d
    iget v3, v9, Lru/stalker/anomaly/SquadHud$Merc;->type:I

    aget-object v2, v2, v3

    :goto_e
    if-eqz v2, :cond_10

    .line 662
    iget-object v3, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    invoke-virtual {v3, v13}, Landroid/graphics/Paint;->setColor(I)V

    .line 663
    iget-object v3, v0, Lru/stalker/anomaly/SquadHud;->rf:Landroid/graphics/RectF;

    sub-float v4, v8, v7

    iget v5, v0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float v6, v5, v20

    add-float/2addr v4, v6

    sub-float v6, v15, v7

    mul-float v27, v5, v20

    add-float v6, v6, v27

    add-float v27, v8, v7

    mul-float v28, v5, v20

    sub-float v13, v27, v28

    add-float v27, v15, v7

    mul-float v5, v5, v20

    sub-float v5, v27, v5

    invoke-virtual {v3, v4, v6, v13, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 664
    iget-object v3, v0, Lru/stalker/anomaly/SquadHud;->rf:Landroid/graphics/RectF;

    iget-object v4, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v12, v3, v4}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;Landroid/graphics/Rect;Landroid/graphics/RectF;Landroid/graphics/Paint;)V

    .line 666
    :cond_10
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 667
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    const v3, 0x40266666    # 2.6f

    iget v4, v0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float/2addr v4, v3

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 668
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    const/high16 v3, -0x80000000

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 669
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v8, v15, v7, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 670
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->rf:Landroid/graphics/RectF;

    sub-float v3, v8, v7

    sub-float v4, v15, v7

    add-float v13, v8, v7

    add-float v5, v15, v7

    invoke-virtual {v2, v3, v4, v13, v5}, Landroid/graphics/RectF;->set(FFFF)V

    .line 671
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 672
    iget v2, v9, Lru/stalker/anomaly/SquadHud$Merc;->ghost:F

    iget v3, v9, Lru/stalker/anomaly/SquadHud$Merc;->shown:F

    cmpl-float v2, v2, v3

    if-lez v2, :cond_11

    .line 673
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    const/16 v3, -0x1950

    const v4, 0x3f4ccccd    # 0.8f

    invoke-static {v3, v4}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 674
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->rf:Landroid/graphics/RectF;

    const/high16 v3, 0x43b40000    # 360.0f

    iget v4, v9, Lru/stalker/anomaly/SquadHud$Merc;->ghost:F

    mul-float/2addr v4, v3

    move v3, v5

    const/4 v5, 0x0

    iget-object v6, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    move/from16 v27, v3

    const/high16 v3, -0x3d4c0000    # -90.0f

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    goto :goto_f

    :cond_11
    move/from16 v27, v5

    .line 676
    :goto_f
    iget-object v1, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    const v28, 0x3ee66666    # 0.45f

    if-eqz v24, :cond_12

    const v2, 0x3f0ccccd    # 0.55f

    mul-float v3, v26, v28

    add-float/2addr v3, v2

    invoke-static {v14, v3}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v3

    goto :goto_10

    :cond_12
    move v3, v10

    :goto_10
    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 677
    iget v1, v9, Lru/stalker/anomaly/SquadHud$Merc;->shown:F

    const v2, 0x3a83126f    # 0.001f

    cmpl-float v1, v1, v2

    if-lez v1, :cond_13

    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->rf:Landroid/graphics/RectF;

    const/high16 v1, 0x43b40000    # 360.0f

    iget v3, v9, Lru/stalker/anomaly/SquadHud$Merc;->shown:F

    mul-float v4, v3, v1

    const/4 v5, 0x0

    iget-object v6, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    const/high16 v3, -0x3d4c0000    # -90.0f

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawArc(Landroid/graphics/RectF;FFZLandroid/graphics/Paint;)V

    goto :goto_11

    :cond_13
    move-object/from16 v1, p1

    .line 678
    :goto_11
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Cap;->BUTT:Landroid/graphics/Paint$Cap;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 680
    iget-boolean v2, v9, Lru/stalker/anomaly/SquadHud$Merc;->player:Z

    if-eqz v2, :cond_14

    const/4 v2, 0x0

    goto :goto_12

    :cond_14
    iget v2, v9, Lru/stalker/anomaly/SquadHud$Merc;->type:I

    add-int/lit8 v2, v2, 0x1

    int-to-float v2, v2

    const v3, 0x40866666    # 4.2f

    mul-float/2addr v2, v3

    iget v3, v0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float/2addr v2, v3

    :goto_12
    iget v3, v0, Lru/stalker/anomaly/SquadHud;->d:F

    const/high16 v34, 0x40a00000    # 5.0f

    mul-float v4, v3, v34

    add-float/2addr v2, v4

    mul-float v3, v3, v35

    sub-float v27, v27, v3

    .line 681
    iget-boolean v3, v9, Lru/stalker/anomaly/SquadHud$Merc;->player:Z

    const v38, 0x3fcccccd    # 1.6f

    if-eqz v3, :cond_16

    .line 683
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->small:Landroid/text/TextPaint;

    const-string v3, "\u0418\u0413\u0420\u041e\u041a"

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v2

    iget v4, v0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float v5, v4, v22

    add-float/2addr v2, v5

    .line 684
    iget-object v5, v0, Lru/stalker/anomaly/SquadHud;->rf:Landroid/graphics/RectF;

    div-float v2, v2, v20

    sub-float v6, v8, v2

    mul-float v19, v4, v34

    sub-float v12, v27, v19

    add-float/2addr v2, v8

    mul-float v4, v4, v34

    add-float v4, v27, v4

    invoke-virtual {v5, v6, v12, v2, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 685
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 686
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    const v4, -0x19eff1f5

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 687
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->rf:Landroid/graphics/RectF;

    iget v4, v0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float v5, v4, v34

    mul-float v4, v4, v34

    iget-object v6, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v5, v4, v6}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 688
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->small:Landroid/text/TextPaint;

    invoke-virtual {v2}, Landroid/text/TextPaint;->getColor()I

    move-result v2

    .line 689
    iget-object v4, v0, Lru/stalker/anomaly/SquadHud;->small:Landroid/text/TextPaint;

    iget-boolean v5, v9, Lru/stalker/anomaly/SquadHud$Merc;->dead:Z

    if-eqz v5, :cond_15

    goto :goto_13

    :cond_15
    const v29, -0xad2738

    :goto_13
    move/from16 v5, v29

    invoke-virtual {v4, v5}, Landroid/text/TextPaint;->setColor(I)V

    .line 690
    invoke-static {v3}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget-object v5, v0, Lru/stalker/anomaly/SquadHud;->small:Landroid/text/TextPaint;

    invoke-virtual {v5, v3}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v3

    div-float v3, v3, v20

    sub-float v3, v8, v3

    const v5, 0x404ccccd    # 3.2f

    iget v6, v0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float/2addr v6, v5

    add-float v5, v27, v6

    iget-object v6, v0, Lru/stalker/anomaly/SquadHud;->small:Landroid/text/TextPaint;

    invoke-virtual {v1, v4, v3, v5, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 691
    iget-object v3, v0, Lru/stalker/anomaly/SquadHud;->small:Landroid/text/TextPaint;

    invoke-virtual {v3, v2}, Landroid/text/TextPaint;->setColor(I)V

    goto/16 :goto_16

    .line 693
    :cond_16
    iget-object v3, v0, Lru/stalker/anomaly/SquadHud;->rf:Landroid/graphics/RectF;

    div-float v2, v2, v20

    sub-float v12, v8, v2

    iget v4, v0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float v5, v4, v19

    sub-float v5, v27, v5

    add-float/2addr v2, v8

    const/high16 v6, 0x40900000    # 4.5f

    mul-float/2addr v4, v6

    add-float v4, v27, v4

    invoke-virtual {v3, v12, v5, v2, v4}, Landroid/graphics/RectF;->set(FFFF)V

    .line 694
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 695
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    const v3, -0x19eff1f5

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 696
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->rf:Landroid/graphics/RectF;

    iget v3, v0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float v4, v3, v19

    mul-float v3, v3, v19

    iget-object v5, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v4, v3, v5}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 697
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 698
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    const v3, 0x3f8ccccd    # 1.1f

    iget v4, v0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float/2addr v4, v3

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 699
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    iget-boolean v3, v9, Lru/stalker/anomaly/SquadHud$Merc;->dead:Z

    if-eqz v3, :cond_17

    goto :goto_14

    :cond_17
    const v29, -0x1361a2

    :goto_14
    move/from16 v3, v29

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    move/from16 v2, v31

    .line 700
    :goto_15
    iget v3, v9, Lru/stalker/anomaly/SquadHud$Merc;->type:I

    if-gt v2, v3, :cond_18

    .line 701
    iget v3, v0, Lru/stalker/anomaly/SquadHud;->d:F

    const v4, 0x40933333    # 4.6f

    mul-float/2addr v4, v3

    add-float/2addr v4, v12

    int-to-float v5, v2

    const v6, 0x40866666    # 4.2f

    mul-float/2addr v5, v6

    mul-float/2addr v5, v3

    add-float/2addr v4, v5

    mul-float v5, v3, v38

    sub-float v5, v4, v5

    const v19, 0x3f99999a    # 1.2f

    mul-float v6, v3, v19

    sub-float v6, v27, v6

    mul-float v3, v3, v19

    add-float v3, v27, v3

    move/from16 v20, v2

    move v2, v5

    move v5, v3

    move v3, v6

    .line 702
    iget-object v6, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move v2, v4

    .line 703
    iget v1, v0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float v3, v1, v19

    add-float v3, v27, v3

    mul-float v4, v1, v38

    add-float/2addr v4, v2

    mul-float v1, v1, v19

    sub-float v5, v27, v1

    iget-object v6, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v2, v20, 0x1

    goto :goto_15

    .line 706
    :cond_18
    :goto_16
    iget-boolean v1, v9, Lru/stalker/anomaly/SquadHud$Merc;->dead:Z

    const v12, 0x3f59999a    # 0.85f

    if-eqz v1, :cond_19

    .line 707
    iget-object v1, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    const v2, 0x400ccccd    # 2.2f

    iget v3, v0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float/2addr v3, v2

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 708
    iget-object v1, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    invoke-static {v14, v12}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v2

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setColor(I)V

    mul-float v7, v7, v28

    sub-float v2, v8, v7

    sub-float v3, v15, v7

    add-float v4, v8, v7

    add-float v5, v15, v7

    .line 710
    iget-object v6, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 711
    iget-object v6, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    move v1, v4

    move v4, v2

    move v2, v1

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto :goto_17

    :cond_19
    move-object/from16 v1, p1

    .line 713
    :goto_17
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 716
    iget v2, v0, Lru/stalker/anomaly/SquadHud;->d:F

    const/high16 v7, 0x41000000    # 8.0f

    mul-float v3, v2, v7

    add-float/2addr v13, v3

    mul-float v3, v2, v7

    sub-float v8, v36, v3

    const/high16 v3, 0x41800000    # 16.0f

    mul-float/2addr v2, v3

    add-float v2, p4, v2

    .line 718
    iget-boolean v3, v9, Lru/stalker/anomaly/SquadHud$Merc;->dead:Z

    if-eqz v3, :cond_1a

    const-string v3, ""

    goto :goto_18

    :cond_1a
    iget v3, v9, Lru/stalker/anomaly/SquadHud$Merc;->shown:F

    const/high16 v4, 0x42c80000    # 100.0f

    mul-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    new-instance v4, Ljava/lang/StringBuilder;

    invoke-direct {v4}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v3, "%"

    invoke-virtual {v4, v3}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v4}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v3

    .line 719
    :goto_18
    iget-object v4, v0, Lru/stalker/anomaly/SquadHud;->tag:Landroid/text/TextPaint;

    const v15, 0x3f19999a    # 0.6f

    if-eqz v24, :cond_1b

    const v5, 0x3ecccccd    # 0.4f

    mul-float v5, v5, v26

    add-float/2addr v5, v15

    invoke-static {v14, v5}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v5

    goto :goto_19

    :cond_1b
    move v5, v10

    :goto_19
    invoke-virtual {v4, v5}, Landroid/text/TextPaint;->setColor(I)V

    .line 720
    iget-object v4, v0, Lru/stalker/anomaly/SquadHud;->tag:Landroid/text/TextPaint;

    invoke-virtual {v4, v3}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v4

    .line 721
    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v5

    if-nez v5, :cond_1c

    invoke-static {v3}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    sub-float v5, v8, v4

    iget-object v6, v0, Lru/stalker/anomaly/SquadHud;->tag:Landroid/text/TextPaint;

    invoke-virtual {v1, v3, v5, v2, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 722
    :cond_1c
    iget-object v3, v0, Lru/stalker/anomaly/SquadHud;->name:Landroid/text/TextPaint;

    iget-boolean v5, v9, Lru/stalker/anomaly/SquadHud$Merc;->dead:Z

    if-eqz v5, :cond_1d

    const v5, -0x757d8a

    goto :goto_1a

    :cond_1d
    const v5, -0x161d13

    :goto_1a
    invoke-virtual {v3, v5}, Landroid/text/TextPaint;->setColor(I)V

    .line 723
    iget-object v3, v9, Lru/stalker/anomaly/SquadHud$Merc;->name:Ljava/lang/String;

    invoke-virtual {v3}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_1f

    iget-boolean v3, v9, Lru/stalker/anomaly/SquadHud$Merc;->player:Z

    if-eqz v3, :cond_1e

    const-string v3, "\u041d\u0430\u043f\u0430\u0440\u043d\u0438\u043a"

    goto :goto_1b

    :cond_1e
    const-string v3, "\u041d\u0430\u0451\u043c\u043d\u0438\u043a"

    goto :goto_1b

    :cond_1f
    iget-object v3, v9, Lru/stalker/anomaly/SquadHud$Merc;->name:Ljava/lang/String;

    .line 724
    :goto_1b
    iget-object v5, v0, Lru/stalker/anomaly/SquadHud;->name:Landroid/text/TextPaint;

    iget v6, v0, Lru/stalker/anomaly/SquadHud;->d:F

    move/from16 p5, v7

    mul-float v7, v6, v18

    sub-float v4, v8, v4

    mul-float v6, v6, v34

    sub-float/2addr v4, v6

    sub-float/2addr v4, v13

    invoke-static {v7, v4}, Ljava/lang/Math;->max(FF)F

    move-result v4

    sget-object v6, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v3, v5, v4, v6}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v3

    invoke-interface {v3}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v3

    invoke-static {v3}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v3

    iget-object v4, v0, Lru/stalker/anomaly/SquadHud;->name:Landroid/text/TextPaint;

    invoke-virtual {v1, v3, v13, v2, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 727
    iget v2, v0, Lru/stalker/anomaly/SquadHud;->d:F

    const/high16 v3, 0x41b00000    # 22.0f

    mul-float/2addr v3, v2

    add-float v3, p4, v3

    const/high16 v4, 0x40e00000    # 7.0f

    mul-float v7, v2, v4

    sub-float v4, v8, v13

    mul-float v19, v2, v38

    mul-float v16, v16, v19

    sub-float v4, v4, v16

    div-float v16, v4, v18

    move/from16 v4, v31

    :goto_1c
    int-to-float v2, v4

    cmpg-float v5, v2, v18

    if-gez v5, :cond_23

    add-float v5, v16, v19

    mul-float/2addr v5, v2

    add-float/2addr v5, v13

    move v6, v4

    add-float v4, v5, v16

    div-float v20, v2, v18

    add-int/lit8 v2, v6, 0x1

    int-to-float v6, v2

    div-float v27, v6, v18

    .line 731
    iget-object v6, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    move/from16 p6, v15

    const v15, 0x2effffff

    invoke-virtual {v6, v15}, Landroid/graphics/Paint;->setColor(I)V

    add-float v44, v3, v7

    .line 732
    iget-object v6, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    move v15, v2

    move v2, v5

    move/from16 v5, v44

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 733
    iget v1, v9, Lru/stalker/anomaly/SquadHud$Merc;->ghost:F

    sub-float v1, v1, v20

    sub-float v27, v27, v20

    div-float v1, v1, v27

    move/from16 v4, v35

    invoke-static {v4, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const/4 v4, 0x0

    invoke-static {v4, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    cmpl-float v6, v1, v4

    if-lez v6, :cond_20

    .line 734
    iget v4, v9, Lru/stalker/anomaly/SquadHud$Merc;->ghost:F

    iget v6, v9, Lru/stalker/anomaly/SquadHud$Merc;->shown:F

    cmpl-float v4, v4, v6

    if-lez v4, :cond_20

    .line 735
    iget-object v4, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    const/16 v6, -0x1950

    invoke-static {v6, v12}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v6

    invoke-virtual {v4, v6}, Landroid/graphics/Paint;->setColor(I)V

    mul-float v1, v1, v16

    add-float v4, v2, v1

    .line 736
    iget-object v6, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 738
    :cond_20
    iget v1, v9, Lru/stalker/anomaly/SquadHud$Merc;->shown:F

    sub-float v1, v1, v20

    div-float v1, v1, v27

    const/high16 v4, 0x3f800000    # 1.0f

    invoke-static {v4, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const/4 v6, 0x0

    invoke-static {v6, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    cmpl-float v20, v1, v6

    if-lez v20, :cond_22

    if-eqz v24, :cond_21

    const/16 v6, -0x6580

    mul-float v4, v26, p6

    .line 740
    invoke-static {v14, v6, v4}, Lru/stalker/anomaly/SettingsWidgets;->mix(IIF)I

    move-result v4

    goto :goto_1d

    :cond_21
    move v4, v10

    .line 741
    :goto_1d
    iget-object v6, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    const/4 v12, -0x1

    invoke-virtual {v6, v12}, Landroid/graphics/Paint;->setColor(I)V

    .line 742
    iget-object v6, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    new-instance v40, Landroid/graphics/LinearGradient;

    const v14, 0x3eb33333    # 0.35f

    invoke-static {v4, v12, v14}, Lru/stalker/anomaly/SettingsWidgets;->mix(IIF)I

    move-result v45

    sget-object v47, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    const/16 v41, 0x0

    const/16 v43, 0x0

    move/from16 v42, v3

    move/from16 v46, v4

    move/from16 v44, v5

    invoke-direct/range {v40 .. v47}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    move-object/from16 v4, v40

    invoke-virtual {v6, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    mul-float v1, v1, v16

    add-float v4, v2, v1

    .line 743
    iget-object v6, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    move-object/from16 v1, p1

    const/high16 v35, 0x3f800000    # 1.0f

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawRect(FFFFLandroid/graphics/Paint;)V

    .line 744
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    const/4 v4, 0x0

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    goto :goto_1e

    :cond_22
    move-object/from16 v1, p1

    move/from16 v35, v4

    const/4 v4, 0x0

    const/4 v12, -0x1

    :goto_1e
    move v4, v15

    const v12, 0x3f59999a    # 0.85f

    const v14, -0x1aafc6

    move/from16 v15, p6

    goto/16 :goto_1c

    :cond_23
    move/from16 p6, v15

    .line 749
    iget v2, v0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float v2, v2, p5

    sub-float v14, v33, v2

    .line 752
    iget-boolean v2, v9, Lru/stalker/anomaly/SquadHud$Merc;->dead:Z

    if-eqz v2, :cond_24

    const-string v2, ""

    :goto_1f
    const v3, -0x1aafc6

    goto :goto_21

    :cond_24
    if-nez v23, :cond_27

    .line 753
    iget v2, v9, Lru/stalker/anomaly/SquadHud$Merc;->dist:I

    if-gez v2, :cond_25

    goto :goto_20

    :cond_25
    if-eqz v21, :cond_26

    .line 754
    iget v2, v9, Lru/stalker/anomaly/SquadHud$Merc;->dist:I

    new-instance v3, Ljava/lang/StringBuilder;

    const-string v4, "\u0411\u041e\u0419 \u00b7 "

    invoke-direct {v3, v4}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " \u043c"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    goto :goto_1f

    .line 755
    :cond_26
    iget v2, v9, Lru/stalker/anomaly/SquadHud$Merc;->dist:I

    new-instance v3, Ljava/lang/StringBuilder;

    invoke-direct {v3}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(I)Ljava/lang/StringBuilder;

    const-string v2, " \u043c"

    invoke-virtual {v3, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v3}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    const v3, -0x363d52

    goto :goto_21

    .line 753
    :cond_27
    :goto_20
    const-string v2, "\u0412 \u041f\u0423\u0422\u0418"

    const v3, -0x35900e

    .line 756
    :goto_21
    iget-object v4, v0, Lru/stalker/anomaly/SquadHud;->small:Landroid/text/TextPaint;

    if-eqz v21, :cond_28

    const v3, 0x3e99999a    # 0.3f

    mul-float v3, v3, v26

    const v5, 0x3f333333    # 0.7f

    add-float/2addr v3, v5

    const v5, -0x1aafc6

    invoke-static {v5, v3}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v3

    :cond_28
    invoke-virtual {v4, v3}, Landroid/text/TextPaint;->setColor(I)V

    .line 757
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v3

    if-eqz v3, :cond_29

    const/16 v30, 0x0

    goto :goto_22

    :cond_29
    iget-object v3, v0, Lru/stalker/anomaly/SquadHud;->small:Landroid/text/TextPaint;

    invoke-virtual {v3, v2}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v3

    move/from16 v30, v3

    :goto_22
    const/4 v4, 0x0

    cmpl-float v3, v30, v4

    if-lez v3, :cond_2a

    .line 758
    invoke-static {v2}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    sub-float v3, v8, v30

    iget-object v4, v0, Lru/stalker/anomaly/SquadHud;->small:Landroid/text/TextPaint;

    invoke-virtual {v1, v2, v3, v14, v4}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 759
    :cond_2a
    iget v2, v0, Lru/stalker/anomaly/SquadHud;->d:F

    const v3, 0x40933333    # 4.6f

    mul-float/2addr v3, v2

    sub-float v8, v8, v30

    sub-float v4, v8, v3

    const/high16 v5, 0x40400000    # 3.0f

    mul-float/2addr v2, v5

    sub-float/2addr v4, v2

    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->small:Landroid/text/TextPaint;

    invoke-virtual {v2}, Landroid/text/TextPaint;->getTextSize()F

    move-result v2

    const v5, 0x3ea8f5c3    # 0.33f

    mul-float/2addr v2, v5

    sub-float v2, v14, v2

    .line 760
    iget-boolean v5, v9, Lru/stalker/anomaly/SquadHud$Merc;->dead:Z

    if-nez v5, :cond_2b

    if-nez v23, :cond_2b

    iget v5, v9, Lru/stalker/anomaly/SquadHud$Merc;->dist:I

    if-ltz v5, :cond_2b

    goto :goto_23

    :cond_2b
    move/from16 v17, v31

    :goto_23
    if-eqz v17, :cond_2d

    .line 762
    invoke-virtual {v1}, Landroid/graphics/Canvas;->save()I

    .line 763
    iget v5, v9, Lru/stalker/anomaly/SquadHud$Merc;->bearingShown:F

    invoke-virtual {v1, v5, v4, v2}, Landroid/graphics/Canvas;->rotate(FFF)V

    .line 764
    iget-object v5, v0, Lru/stalker/anomaly/SquadHud;->path:Landroid/graphics/Path;

    invoke-virtual {v5}, Landroid/graphics/Path;->reset()V

    .line 765
    iget-object v5, v0, Lru/stalker/anomaly/SquadHud;->path:Landroid/graphics/Path;

    sub-float v6, v2, v3

    invoke-virtual {v5, v4, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 766
    iget-object v5, v0, Lru/stalker/anomaly/SquadHud;->path:Landroid/graphics/Path;

    const v6, 0x3f47ae14    # 0.78f

    mul-float/2addr v6, v3

    add-float v7, v4, v6

    const v10, 0x3f3851ec    # 0.72f

    mul-float/2addr v10, v3

    add-float/2addr v10, v2

    invoke-virtual {v5, v7, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 767
    iget-object v5, v0, Lru/stalker/anomaly/SquadHud;->path:Landroid/graphics/Path;

    const/high16 v7, 0x3e800000    # 0.25f

    mul-float/2addr v7, v3

    add-float/2addr v2, v7

    invoke-virtual {v5, v4, v2}, Landroid/graphics/Path;->lineTo(FF)V

    .line 768
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->path:Landroid/graphics/Path;

    sub-float v5, v4, v6

    invoke-virtual {v2, v5, v10}, Landroid/graphics/Path;->lineTo(FF)V

    .line 769
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->path:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 770
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    if-eqz v21, :cond_2c

    const v5, -0x1aafc6

    goto :goto_24

    :cond_2c
    const v5, -0x1361a2

    :goto_24
    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 771
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->path:Landroid/graphics/Path;

    iget-object v5, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v5}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 772
    invoke-virtual {v1}, Landroid/graphics/Canvas;->restore()V

    .line 776
    :cond_2d
    iget-boolean v2, v9, Lru/stalker/anomaly/SquadHud$Merc;->dead:Z

    if-eqz v2, :cond_2e

    const v2, 0x3f666666    # 0.9f

    const v5, -0x1aafc6

    invoke-static {v5, v2}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v2

    const-string v6, "\u041f\u043e\u0433\u0438\u0431 \u0432 \u0431\u043e\u044e"

    goto :goto_27

    :cond_2e
    const v5, -0x1aafc6

    if-eqz v24, :cond_2f

    const v2, 0x3ecccccd    # 0.4f

    mul-float v2, v2, v26

    add-float v2, v2, p6

    .line 777
    invoke-static {v5, v2}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v2

    const-string v6, "\u0422\u044f\u0436\u0435\u043b\u043e \u0440\u0430\u043d\u0435\u043d"

    goto :goto_27

    .line 778
    :cond_2f
    iget v2, v9, Lru/stalker/anomaly/SquadHud$Merc;->hp:F

    cmpg-float v2, v2, p6

    if-gez v2, :cond_31

    iget-object v2, v9, Lru/stalker/anomaly/SquadHud$Merc;->weapon:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_30

    const-string v2, ""

    goto :goto_25

    :cond_30
    iget-object v2, v9, Lru/stalker/anomaly/SquadHud$Merc;->weapon:Ljava/lang/String;

    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, " \u00b7 "

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v2

    :goto_25
    new-instance v5, Ljava/lang/StringBuilder;

    const-string v6, "\u0420\u0430\u043d\u0435\u043d"

    invoke-direct {v5, v6}, Ljava/lang/StringBuilder;-><init>(Ljava/lang/String;)V

    invoke-virtual {v5, v2}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v5}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v6

    const v2, -0xd3eb2

    goto :goto_27

    .line 779
    :cond_31
    iget-boolean v2, v9, Lru/stalker/anomaly/SquadHud$Merc;->player:Z

    if-eqz v2, :cond_32

    const v2, -0xad2738

    const v5, 0x3f59999a    # 0.85f

    invoke-static {v2, v5}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v2

    const-string v6, "\u041d\u0430\u043f\u0430\u0440\u043d\u0438\u043a \u043f\u043e \u043e\u0442\u0440\u044f\u0434\u0443"

    goto :goto_27

    .line 780
    :cond_32
    iget-object v2, v9, Lru/stalker/anomaly/SquadHud$Merc;->weapon:Ljava/lang/String;

    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v2

    if-eqz v2, :cond_33

    const-string v2, "\u041f\u0440\u0438\u043a\u0440\u044b\u0432\u0430\u0435\u0442"

    goto :goto_26

    :cond_33
    iget-object v2, v9, Lru/stalker/anomaly/SquadHud$Merc;->weapon:Ljava/lang/String;

    :goto_26
    move-object v6, v2

    const v2, -0x72655f

    .line 781
    :goto_27
    iget-object v5, v0, Lru/stalker/anomaly/SquadHud;->small:Landroid/text/TextPaint;

    invoke-virtual {v5, v2}, Landroid/text/TextPaint;->setColor(I)V

    if-eqz v17, :cond_34

    sub-float v8, v4, v3

    .line 782
    :cond_34
    iget v2, v0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float v22, v22, v2

    sub-float v8, v8, v22

    sub-float/2addr v8, v13

    .line 783
    iget-object v3, v0, Lru/stalker/anomaly/SquadHud;->small:Landroid/text/TextPaint;

    mul-float v2, v2, v18

    invoke-static {v2, v8}, Ljava/lang/Math;->max(FF)F

    move-result v2

    sget-object v4, Landroid/text/TextUtils$TruncateAt;->END:Landroid/text/TextUtils$TruncateAt;

    invoke-static {v6, v3, v2, v4}, Landroid/text/TextUtils;->ellipsize(Ljava/lang/CharSequence;Landroid/text/TextPaint;FLandroid/text/TextUtils$TruncateAt;)Ljava/lang/CharSequence;

    move-result-object v2

    invoke-interface {v2}, Ljava/lang/CharSequence;->toString()Ljava/lang/String;

    move-result-object v2

    invoke-static {v2}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v2

    iget-object v3, v0, Lru/stalker/anomaly/SquadHud;->small:Landroid/text/TextPaint;

    invoke-virtual {v1, v2, v13, v14, v3}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 786
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->rf:Landroid/graphics/RectF;

    iget v3, v0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float v4, v3, v25

    add-float v4, p3, v4

    mul-float v5, v3, v25

    add-float v5, p4, v5

    mul-float v6, v3, v25

    sub-float v6, v36, v6

    mul-float v3, v3, v25

    sub-float v14, v33, v3

    invoke-virtual {v2, v4, v5, v6, v14}, Landroid/graphics/RectF;->set(FFFF)V

    .line 787
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 788
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    if-nez v21, :cond_36

    if-eqz v24, :cond_35

    goto :goto_28

    :cond_35
    move/from16 v8, v35

    goto :goto_29

    :cond_36
    :goto_28
    const v8, 0x3fb33333    # 1.4f

    :goto_29
    iget v3, v0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float/2addr v8, v3

    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 789
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    iget-boolean v3, v9, Lru/stalker/anomaly/SquadHud$Merc;->dead:Z

    if-eqz v3, :cond_37

    const v3, 0x66803028

    goto :goto_2b

    :cond_37
    if-nez v21, :cond_39

    if-eqz v24, :cond_38

    goto :goto_2a

    :cond_38
    const v3, -0x267fc9

    const v4, 0x3ea3d70a    # 0.32f

    invoke-static {v3, v4}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v3

    goto :goto_2b

    :cond_39
    :goto_2a
    mul-float v26, v26, v25

    add-float v3, v26, v28

    const v5, -0x1aafc6

    invoke-static {v5, v3}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v3

    :goto_2b
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 790
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->rf:Landroid/graphics/RectF;

    iget-object v3, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v11, v11, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 791
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    move/from16 v2, v37

    .line 792
    invoke-virtual {v1, v2}, Landroid/graphics/Canvas;->restoreToCount(I)V

    return-void
.end method

.method private drawHead(Landroid/graphics/Canvas;FFJ)V
    .locals 25

    move-object/from16 v0, p0

    move-object/from16 v1, p1

    move/from16 v4, p3

    move-wide/from16 v10, p4

    .line 520
    invoke-direct {v0}, Lru/stalker/anomaly/SquadHud;->headWidth()F

    move-result v2

    sub-float v3, p2, v2

    const/high16 v12, 0x40000000    # 2.0f

    div-float v13, v3, v12

    add-float v14, v13, v2

    iget v2, v0, Lru/stalker/anomaly/SquadHud;->headH:F

    add-float v6, v4, v2

    .line 521
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->headRect:Landroid/graphics/RectF;

    iget v3, v0, Lru/stalker/anomaly/SquadHud;->d:F

    const/high16 v5, 0x40c00000    # 6.0f

    mul-float v7, v3, v5

    sub-float v7, v13, v7

    iget v8, v0, Lru/stalker/anomaly/SquadHud;->pad:F

    sub-float v8, v4, v8

    mul-float/2addr v5, v3

    add-float/2addr v5, v14

    const/high16 v15, 0x40800000    # 4.0f

    mul-float/2addr v3, v15

    add-float/2addr v3, v6

    invoke-virtual {v2, v7, v8, v5, v3}, Landroid/graphics/RectF;->set(FFFF)V

    .line 522
    iget v2, v0, Lru/stalker/anomaly/SquadHud;->headH:F

    div-float/2addr v2, v12

    .line 523
    iget-object v3, v0, Lru/stalker/anomaly/SquadHud;->rf:Landroid/graphics/RectF;

    invoke-virtual {v3, v13, v4, v14, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 524
    invoke-direct {v0}, Lru/stalker/anomaly/SquadHud;->anyCombat()Z

    move-result v16

    long-to-double v7, v10

    const-wide v17, 0x408f400000000000L    # 1000.0

    div-double v7, v7, v17

    const-wide v17, 0x400921fb54442d18L    # Math.PI

    mul-double v7, v7, v17

    const-wide v17, 0x4003333333333333L    # 2.4

    mul-double v7, v7, v17

    .line 525
    invoke-static {v7, v8}, Ljava/lang/Math;->sin(D)D

    move-result-wide v7

    double-to-float v3, v7

    const/high16 v5, 0x3f000000    # 0.5f

    mul-float/2addr v3, v5

    add-float v17, v3, v5

    .line 526
    iget-object v3, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    sget-object v5, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 527
    iget-object v3, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    const/4 v5, -0x1

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 528
    iget-object v3, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    move v7, v2

    new-instance v2, Landroid/graphics/LinearGradient;

    iget-boolean v8, v0, Lru/stalker/anomaly/SquadHud;->dragging:Z

    if-eqz v8, :cond_0

    const v8, -0xfcfd8ee

    goto :goto_0

    :cond_0
    const v8, -0x1fe5e8ee

    :goto_0
    const v9, -0x1ff3f4f8

    move/from16 v18, v7

    move v7, v8

    move v8, v9

    sget-object v9, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    move-object/from16 v19, v3

    const/4 v3, 0x0

    move/from16 v20, v5

    const/4 v5, 0x0

    move/from16 p2, v18

    move/from16 v18, v15

    move/from16 v15, p2

    move/from16 p2, v12

    move-object/from16 v12, v19

    invoke-direct/range {v2 .. v9}, Landroid/graphics/LinearGradient;-><init>(FFFFIILandroid/graphics/Shader$TileMode;)V

    move v7, v6

    invoke-virtual {v12, v2}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 529
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->rf:Landroid/graphics/RectF;

    iget-object v3, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v15, v15, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 530
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    const/4 v3, 0x0

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 531
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 532
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    iget-boolean v3, v0, Lru/stalker/anomaly/SquadHud;->dragging:Z

    if-eqz v3, :cond_1

    const v3, 0x3fcccccd    # 1.6f

    iget v4, v0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float/2addr v4, v3

    goto :goto_1

    :cond_1
    iget v4, v0, Lru/stalker/anomaly/SquadHud;->d:F

    :goto_1
    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 533
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    const v8, 0x3ecccccd    # 0.4f

    const v3, 0x3f0ccccd    # 0.55f

    const v9, -0x1aafc6

    if-eqz v16, :cond_2

    mul-float v4, v17, v8

    add-float/2addr v4, v3

    invoke-static {v9, v4}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v3

    goto :goto_2

    :cond_2
    iget-boolean v4, v0, Lru/stalker/anomaly/SquadHud;->dragging:Z

    if-nez v4, :cond_3

    iget-boolean v4, v0, Lru/stalker/anomaly/SquadHud;->pressHead:Z

    if-eqz v4, :cond_4

    :cond_3
    const v3, 0x3f733333    # 0.95f

    :cond_4
    const v4, -0x267fc9

    invoke-static {v4, v3}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v3

    :goto_2
    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 534
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->rf:Landroid/graphics/RectF;

    iget-object v3, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v15, v15, v3}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 535
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const/high16 v2, 0x41500000    # 13.0f

    .line 537
    iget v3, v0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float/2addr v3, v2

    add-float v2, v13, v3

    iget v3, v0, Lru/stalker/anomaly/SquadHud;->headH:F

    div-float v3, v3, p2

    add-float v12, p3, v3

    .line 538
    iget-object v3, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 539
    iget-object v3, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    iget v4, v0, Lru/stalker/anomaly/SquadHud;->d:F

    const/high16 v15, 0x3fc00000    # 1.5f

    mul-float/2addr v4, v15

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 540
    iget-object v3, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 541
    iget-object v3, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    const v4, -0x1361a2

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setColor(I)V

    const/16 v19, 0x0

    move/from16 v3, v19

    :goto_3
    const/4 v5, 0x3

    const v6, 0x404ccccd    # 3.2f

    if-ge v3, v5, :cond_5

    .line 543
    iget v5, v0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float v21, v5, v18

    sub-float v21, v12, v21

    int-to-float v4, v3

    mul-float/2addr v4, v6

    mul-float/2addr v4, v5

    add-float v21, v21, v4

    mul-float v4, v5, v18

    sub-float v4, v2, v4

    const v23, 0x40266666    # 2.6f

    mul-float v5, v5, v23

    add-float v5, v21, v5

    .line 544
    iget-object v6, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    move/from16 v24, v4

    move v4, v2

    move/from16 v2, v24

    move/from16 v24, v21

    move/from16 v21, v3

    move/from16 v3, v24

    move/from16 v24, v8

    const v8, -0x1361a2

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    move v2, v4

    .line 545
    iget v1, v0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float v23, v23, v1

    add-float v4, v3, v23

    mul-float v1, v1, v18

    add-float/2addr v1, v2

    iget-object v6, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    move v5, v3

    move v3, v4

    move v4, v1

    move-object/from16 v1, p1

    invoke-virtual/range {v1 .. v6}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-int/lit8 v3, v21, 0x1

    move v4, v8

    move/from16 v8, v24

    goto :goto_3

    :cond_5
    move/from16 v24, v8

    move v8, v4

    .line 547
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 548
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->head:Landroid/text/TextPaint;

    invoke-virtual {v2}, Landroid/text/TextPaint;->descent()F

    move-result v2

    iget-object v3, v0, Lru/stalker/anomaly/SquadHud;->head:Landroid/text/TextPaint;

    invoke-virtual {v3}, Landroid/text/TextPaint;->ascent()F

    move-result v3

    add-float/2addr v2, v3

    div-float v2, v2, p2

    sub-float v2, v12, v2

    const/high16 v3, 0x41c00000    # 24.0f

    .line 549
    iget v4, v0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float/2addr v4, v3

    add-float/2addr v13, v4

    .line 550
    iget-object v3, v0, Lru/stalker/anomaly/SquadHud;->head:Landroid/text/TextPaint;

    invoke-virtual {v3, v8}, Landroid/text/TextPaint;->setColor(I)V

    .line 551
    const-string v3, "\u041e\u0422\u0420\u042f\u0414"

    invoke-static {v3}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v4

    iget-object v5, v0, Lru/stalker/anomaly/SquadHud;->head:Landroid/text/TextPaint;

    invoke-virtual {v1, v4, v13, v2, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 552
    iget-object v4, v0, Lru/stalker/anomaly/SquadHud;->head:Landroid/text/TextPaint;

    invoke-virtual {v4, v3}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v3

    iget v4, v0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float v4, v4, v18

    add-float/2addr v3, v4

    add-float/2addr v13, v3

    .line 554
    iget-object v3, v0, Lru/stalker/anomaly/SquadHud;->mercs:Ljava/util/Map;

    invoke-interface {v3}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v3

    invoke-interface {v3}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v3

    :cond_6
    :goto_4
    invoke-interface {v3}, Ljava/util/Iterator;->hasNext()Z

    move-result v4

    if-eqz v4, :cond_7

    invoke-interface {v3}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v4

    check-cast v4, Lru/stalker/anomaly/SquadHud$Merc;

    iget-boolean v4, v4, Lru/stalker/anomaly/SquadHud$Merc;->dead:Z

    if-nez v4, :cond_6

    add-int/lit8 v19, v19, 0x1

    goto :goto_4

    .line 555
    :cond_7
    iget-object v3, v0, Lru/stalker/anomaly/SquadHud;->tag:Landroid/text/TextPaint;

    const v4, -0x161d13

    invoke-virtual {v3, v4}, Landroid/text/TextPaint;->setColor(I)V

    .line 556
    invoke-static/range {v19 .. v19}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v3

    iget-object v5, v0, Lru/stalker/anomaly/SquadHud;->tag:Landroid/text/TextPaint;

    invoke-virtual {v1, v3, v13, v2, v5}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 557
    iget-object v3, v0, Lru/stalker/anomaly/SquadHud;->tag:Landroid/text/TextPaint;

    invoke-static/range {v19 .. v19}, Ljava/lang/String;->valueOf(I)Ljava/lang/String;

    move-result-object v5

    invoke-virtual {v3, v5}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v3

    const/high16 v19, 0x41000000    # 8.0f

    iget v5, v0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float v5, v5, v19

    add-float/2addr v3, v5

    add-float/2addr v13, v3

    if-eqz v16, :cond_8

    const v16, 0x3f4ccccd    # 0.8f

    .line 559
    iget-object v3, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    const v19, 0x3f19999a    # 0.6f

    mul-float v21, v17, v24

    const/high16 v22, 0x40400000    # 3.0f

    add-float v5, v21, v19

    invoke-static {v9, v5}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v5

    invoke-virtual {v3, v5}, Landroid/graphics/Paint;->setColor(I)V

    .line 560
    iget v3, v0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float v5, v3, v22

    add-float/2addr v5, v13

    const v19, 0x4019999a    # 2.4f

    mul-float v17, v17, v16

    add-float v17, v17, v19

    mul-float v3, v3, v17

    move/from16 v17, v6

    iget-object v6, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v12, v3, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 561
    iget-object v3, v0, Lru/stalker/anomaly/SquadHud;->tag:Landroid/text/TextPaint;

    invoke-virtual {v3, v9}, Landroid/text/TextPaint;->setColor(I)V

    .line 562
    const-string v3, "\u0411\u041e\u0419"

    invoke-static {v3}, Lru/stalker/anomaly/Lang;->t(Ljava/lang/String;)Ljava/lang/String;

    move-result-object v5

    const/high16 v6, 0x41100000    # 9.0f

    iget v9, v0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float/2addr v9, v6

    add-float/2addr v9, v13

    iget-object v6, v0, Lru/stalker/anomaly/SquadHud;->tag:Landroid/text/TextPaint;

    invoke-virtual {v1, v5, v9, v2, v6}, Landroid/graphics/Canvas;->drawText(Ljava/lang/String;FFLandroid/graphics/Paint;)V

    .line 563
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->tag:Landroid/text/TextPaint;

    invoke-virtual {v2, v3}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v2

    const/high16 v3, 0x41800000    # 16.0f

    iget v5, v0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float/2addr v5, v3

    add-float/2addr v2, v5

    add-float/2addr v13, v2

    goto :goto_5

    :cond_8
    move/from16 v17, v6

    const v16, 0x3f4ccccd    # 0.8f

    const/high16 v22, 0x40400000    # 3.0f

    .line 565
    :goto_5
    iget-boolean v2, v0, Lru/stalker/anomaly/SquadHud;->collapsed:Z

    if-eqz v2, :cond_b

    .line 566
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->mercs:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    :goto_6
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    if-eqz v3, :cond_b

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/anomaly/SquadHud$Merc;

    .line 567
    iget v5, v0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float v5, v5, v18

    add-float/2addr v5, v13

    .line 568
    iget-object v6, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    iget-boolean v9, v3, Lru/stalker/anomaly/SquadHud$Merc;->dead:Z

    if-eqz v9, :cond_9

    const v9, -0xa5adb6

    goto :goto_7

    :cond_9
    iget v9, v3, Lru/stalker/anomaly/SquadHud$Merc;->shown:F

    invoke-static {v9}, Lru/stalker/anomaly/SquadHud;->hpColor(F)I

    move-result v9

    :goto_7
    invoke-virtual {v6, v9}, Landroid/graphics/Paint;->setColor(I)V

    const v6, 0x40666666    # 3.6f

    .line 569
    iget v9, v0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float/2addr v9, v6

    iget-object v6, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v12, v9, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 570
    iget-wide v8, v3, Lru/stalker/anomaly/SquadHud$Merc;->hitAt:J

    sub-long v8, v10, v8

    const-wide/16 v23, 0x258

    cmp-long v8, v8, v23

    if-gez v8, :cond_a

    .line 571
    iget-object v8, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    move v9, v7

    iget-wide v6, v3, Lru/stalker/anomaly/SquadHud$Merc;->hitAt:J

    sub-long v6, v10, v6

    long-to-float v3, v6

    const/high16 v6, 0x44160000    # 600.0f

    div-float/2addr v3, v6

    const/high16 v6, 0x3f800000    # 1.0f

    sub-float/2addr v6, v3

    mul-float v6, v6, v16

    const/4 v3, -0x1

    invoke-static {v3, v6}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v6

    invoke-virtual {v8, v6}, Landroid/graphics/Paint;->setColor(I)V

    const v6, 0x40666666    # 3.6f

    .line 572
    iget v7, v0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float/2addr v7, v6

    iget-object v6, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v12, v7, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_8

    :cond_a
    move v9, v7

    const/4 v3, -0x1

    :goto_8
    const/high16 v5, 0x41300000    # 11.0f

    .line 574
    iget v6, v0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float/2addr v6, v5

    add-float/2addr v13, v6

    move v7, v9

    const v8, -0x1361a2

    goto :goto_6

    :cond_b
    move v9, v7

    const/4 v3, -0x1

    .line 578
    invoke-direct {v0}, Lru/stalker/anomaly/SquadHud;->chatShown()Z

    move-result v2

    if-eqz v2, :cond_e

    .line 579
    iget v2, v0, Lru/stalker/anomaly/SquadHud;->d:F

    const/high16 v5, 0x42040000    # 33.0f

    mul-float/2addr v5, v2

    sub-float v5, v14, v5

    .line 580
    iget-object v6, v0, Lru/stalker/anomaly/SquadHud;->chatRect:Landroid/graphics/RectF;

    const/high16 v7, 0x41400000    # 12.0f

    mul-float v8, v2, v7

    sub-float v8, v5, v8

    iget v10, v0, Lru/stalker/anomaly/SquadHud;->pad:F

    sub-float v10, p3, v10

    mul-float/2addr v7, v2

    add-float/2addr v7, v5

    mul-float v2, v2, v18

    add-float/2addr v2, v9

    invoke-virtual {v6, v8, v10, v7, v2}, Landroid/graphics/RectF;->set(FFFF)V

    .line 581
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->rf:Landroid/graphics/RectF;

    iget v6, v0, Lru/stalker/anomaly/SquadHud;->d:F

    const/high16 v7, 0x40e00000    # 7.0f

    mul-float v8, v6, v7

    sub-float v8, v5, v8

    const/high16 v9, 0x40a00000    # 5.0f

    mul-float/2addr v9, v6

    sub-float v9, v12, v9

    mul-float v10, v6, v7

    add-float/2addr v10, v5

    const/high16 v11, 0x40600000    # 3.5f

    mul-float/2addr v6, v11

    add-float/2addr v6, v12

    invoke-virtual {v2, v8, v9, v10, v6}, Landroid/graphics/RectF;->set(FFFF)V

    .line 582
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 583
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    const v6, 0x3fb33333    # 1.4f

    iget v8, v0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float/2addr v8, v6

    invoke-virtual {v2, v8}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 584
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    iget-boolean v6, v0, Lru/stalker/anomaly/SquadHud;->pressChat:Z

    if-eqz v6, :cond_c

    const v6, -0x1361a2

    goto :goto_9

    :cond_c
    const v6, 0x3f59999a    # 0.85f

    invoke-static {v4, v6}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v6

    :goto_9
    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 585
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->rf:Landroid/graphics/RectF;

    iget v6, v0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float v8, v6, v22

    mul-float v6, v6, v22

    iget-object v9, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v8, v6, v9}, Landroid/graphics/Canvas;->drawRoundRect(Landroid/graphics/RectF;FFLandroid/graphics/Paint;)V

    .line 586
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->path:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 587
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->path:Landroid/graphics/Path;

    iget v6, v0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float v8, v6, v22

    sub-float v8, v5, v8

    mul-float/2addr v6, v11

    add-float/2addr v6, v12

    invoke-virtual {v2, v8, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 588
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->path:Landroid/graphics/Path;

    iget v6, v0, Lru/stalker/anomaly/SquadHud;->d:F

    const/high16 v8, 0x40900000    # 4.5f

    mul-float/2addr v8, v6

    sub-float v8, v5, v8

    const/high16 v9, 0x40d00000    # 6.5f

    mul-float/2addr v6, v9

    add-float/2addr v6, v12

    invoke-virtual {v2, v8, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 589
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->path:Landroid/graphics/Path;

    iget v6, v0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float/2addr v6, v11

    add-float/2addr v6, v12

    invoke-virtual {v2, v5, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 590
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->path:Landroid/graphics/Path;

    iget-object v6, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v6}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 591
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    sget-object v6, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    :goto_a
    const/4 v2, 0x1

    if-gt v3, v2, :cond_d

    int-to-float v2, v3

    mul-float v2, v2, v17

    .line 592
    iget v6, v0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float/2addr v2, v6

    add-float/2addr v2, v5

    mul-float v8, v6, v16

    sub-float v8, v12, v8

    const v9, 0x3f666666    # 0.9f

    mul-float/2addr v6, v9

    iget-object v9, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v8, v6, v9}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    add-int/lit8 v3, v3, 0x1

    goto :goto_a

    .line 593
    :cond_d
    iget v2, v0, Lru/stalker/anomaly/SquadHud;->chatUnread:I

    if-lez v2, :cond_f

    .line 594
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    const v6, -0x1361a2

    invoke-virtual {v2, v6}, Landroid/graphics/Paint;->setColor(I)V

    .line 595
    iget v2, v0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float/2addr v7, v2

    add-float/2addr v5, v7

    const/high16 v3, 0x40a00000    # 5.0f

    mul-float/2addr v3, v2

    sub-float v3, v12, v3

    mul-float v2, v2, v22

    iget-object v6, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v5, v3, v2, v6}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto :goto_b

    .line 597
    :cond_e
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->chatRect:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->setEmpty()V

    :cond_f
    :goto_b
    const/high16 v2, 0x41300000    # 11.0f

    .line 599
    iget v3, v0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float/2addr v3, v2

    sub-float/2addr v14, v3

    .line 600
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->path:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    .line 601
    iget-boolean v2, v0, Lru/stalker/anomaly/SquadHud;->collapsed:Z

    if-eqz v2, :cond_10

    .line 602
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->path:Landroid/graphics/Path;

    iget v3, v0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float v5, v3, v22

    sub-float v5, v14, v5

    mul-float/2addr v3, v15

    sub-float v3, v12, v3

    invoke-virtual {v2, v5, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 603
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->path:Landroid/graphics/Path;

    iget v3, v0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float v5, v3, v22

    add-float/2addr v5, v14

    mul-float/2addr v3, v15

    sub-float v3, v12, v3

    invoke-virtual {v2, v5, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 604
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->path:Landroid/graphics/Path;

    const/high16 v3, 0x40200000    # 2.5f

    iget v5, v0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float/2addr v5, v3

    add-float/2addr v12, v5

    invoke-virtual {v2, v14, v12}, Landroid/graphics/Path;->lineTo(FF)V

    goto :goto_c

    .line 606
    :cond_10
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->path:Landroid/graphics/Path;

    iget v3, v0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float v5, v3, v22

    sub-float v5, v14, v5

    mul-float v3, v3, p2

    add-float/2addr v3, v12

    invoke-virtual {v2, v5, v3}, Landroid/graphics/Path;->moveTo(FF)V

    .line 607
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->path:Landroid/graphics/Path;

    iget v3, v0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float v5, v3, v22

    add-float/2addr v5, v14

    mul-float v3, v3, p2

    add-float/2addr v3, v12

    invoke-virtual {v2, v5, v3}, Landroid/graphics/Path;->lineTo(FF)V

    .line 608
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->path:Landroid/graphics/Path;

    iget v3, v0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float v3, v3, p2

    sub-float/2addr v12, v3

    invoke-virtual {v2, v14, v12}, Landroid/graphics/Path;->lineTo(FF)V

    .line 610
    :goto_c
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->path:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 611
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    const/high16 v3, 0x3f400000    # 0.75f

    invoke-static {v4, v3}, Lru/stalker/anomaly/SettingsWidgets;->alpha(IF)I

    move-result v3

    invoke-virtual {v2, v3}, Landroid/graphics/Paint;->setColor(I)V

    .line 612
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->path:Landroid/graphics/Path;

    iget-object v3, v0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    invoke-virtual {v1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    return-void
.end method

.method private fit()V
    .locals 8

    .line 301
    invoke-virtual {p0}, Lru/stalker/anomaly/SquadHud;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    if-eqz v0, :cond_0

    .line 302
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v1

    if-lez v1, :cond_0

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v0

    goto :goto_0

    :cond_0
    invoke-virtual {p0}, Lru/stalker/anomaly/SquadHud;->getResources()Landroid/content/res/Resources;

    move-result-object v0

    invoke-virtual {v0}, Landroid/content/res/Resources;->getDisplayMetrics()Landroid/util/DisplayMetrics;

    move-result-object v0

    iget v0, v0, Landroid/util/DisplayMetrics;->widthPixels:I

    :goto_0
    int-to-float v0, v0

    .line 303
    iget v1, p0, Lru/stalker/anomaly/SquadHud;->d:F

    const/high16 v2, 0x43ec0000    # 472.0f

    mul-float/2addr v2, v1

    sub-float/2addr v0, v2

    const/high16 v2, 0x43c60000    # 396.0f

    mul-float/2addr v2, v1

    .line 304
    iget v3, p0, Lru/stalker/anomaly/SquadHud;->gap:F

    const/high16 v4, 0x40000000    # 2.0f

    mul-float v5, v3, v4

    add-float/2addr v2, v5

    cmpl-float v2, v0, v2

    const/high16 v5, 0x40400000    # 3.0f

    const/high16 v6, 0x431e0000    # 158.0f

    const/4 v7, 0x3

    if-ltz v2, :cond_1

    .line 305
    iput v7, p0, Lru/stalker/anomaly/SquadHud;->colsFit:I

    mul-float/2addr v1, v6

    mul-float/2addr v3, v4

    sub-float/2addr v0, v3

    div-float/2addr v0, v5

    .line 306
    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    iput v0, p0, Lru/stalker/anomaly/SquadHud;->cardW:F

    return-void

    .line 307
    :cond_1
    iget-object v1, p0, Lru/stalker/anomaly/SquadHud;->mercs:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    const/4 v2, 0x4

    if-le v1, v2, :cond_2

    const/high16 v1, 0x43a80000    # 336.0f

    iget v2, p0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float/2addr v2, v1

    iget v1, p0, Lru/stalker/anomaly/SquadHud;->gap:F

    mul-float v3, v1, v4

    add-float/2addr v2, v3

    cmpl-float v2, v0, v2

    if-ltz v2, :cond_2

    .line 308
    iput v7, p0, Lru/stalker/anomaly/SquadHud;->colsFit:I

    mul-float/2addr v1, v4

    sub-float/2addr v0, v1

    div-float/2addr v0, v5

    .line 309
    iput v0, p0, Lru/stalker/anomaly/SquadHud;->cardW:F

    return-void

    :cond_2
    const/4 v1, 0x2

    .line 311
    iput v1, p0, Lru/stalker/anomaly/SquadHud;->colsFit:I

    .line 312
    iget v1, p0, Lru/stalker/anomaly/SquadHud;->d:F

    const/high16 v2, 0x43040000    # 132.0f

    mul-float/2addr v2, v1

    mul-float/2addr v1, v6

    iget v3, p0, Lru/stalker/anomaly/SquadHud;->gap:F

    sub-float/2addr v0, v3

    div-float/2addr v0, v4

    invoke-static {v1, v0}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    iput v0, p0, Lru/stalker/anomaly/SquadHud;->cardW:F

    return-void
.end method

.method private hasMercs()Z
    .locals 2

    .line 288
    iget-object v0, p0, Lru/stalker/anomaly/SquadHud;->mercs:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v0

    invoke-interface {v0}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v0

    :cond_0
    invoke-interface {v0}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_1

    invoke-interface {v0}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    check-cast v1, Lru/stalker/anomaly/SquadHud$Merc;

    iget-boolean v1, v1, Lru/stalker/anomaly/SquadHud$Merc;->player:Z

    if-nez v1, :cond_0

    const/4 v0, 0x1

    return v0

    :cond_1
    const/4 v0, 0x0

    return v0
.end method

.method private headWidth()F
    .locals 4

    const/high16 v0, 0x41d00000    # 26.0f

    .line 334
    iget v1, p0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float/2addr v1, v0

    iget-object v0, p0, Lru/stalker/anomaly/SquadHud;->head:Landroid/text/TextPaint;

    const-string v2, "\u041e\u0422\u0420\u042f\u0414"

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v0

    add-float/2addr v1, v0

    const/high16 v0, 0x41000000    # 8.0f

    iget v2, p0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float/2addr v2, v0

    add-float/2addr v1, v2

    iget-object v0, p0, Lru/stalker/anomaly/SquadHud;->tag:Landroid/text/TextPaint;

    const-string v2, "6"

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v0

    add-float/2addr v1, v0

    const/high16 v0, 0x41b00000    # 22.0f

    iget v2, p0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float/2addr v2, v0

    add-float/2addr v1, v2

    .line 335
    invoke-direct {p0}, Lru/stalker/anomaly/SquadHud;->chatShown()Z

    move-result v0

    if-eqz v0, :cond_0

    const/high16 v0, 0x41c00000    # 24.0f

    iget v2, p0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float/2addr v2, v0

    add-float/2addr v1, v2

    .line 336
    :cond_0
    iget-boolean v0, p0, Lru/stalker/anomaly/SquadHud;->collapsed:Z

    if-eqz v0, :cond_1

    iget-object v0, p0, Lru/stalker/anomaly/SquadHud;->mercs:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    mul-int/lit8 v0, v0, 0xb

    int-to-float v0, v0

    iget v2, p0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float/2addr v0, v2

    const/high16 v3, 0x40c00000    # 6.0f

    mul-float/2addr v2, v3

    add-float/2addr v0, v2

    add-float/2addr v1, v0

    .line 337
    :cond_1
    invoke-direct {p0}, Lru/stalker/anomaly/SquadHud;->anyCombat()Z

    move-result v0

    if-eqz v0, :cond_2

    iget-object v0, p0, Lru/stalker/anomaly/SquadHud;->tag:Landroid/text/TextPaint;

    const-string v2, "\u0411\u041e\u0419"

    invoke-virtual {v0, v2}, Landroid/text/TextPaint;->measureText(Ljava/lang/String;)F

    move-result v0

    const/high16 v2, 0x41800000    # 16.0f

    iget v3, p0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float/2addr v3, v2

    add-float/2addr v0, v3

    add-float/2addr v1, v0

    :cond_2
    return v1
.end method

.method private static hpColor(F)I
    .locals 4

    const v0, 0x3f19999a    # 0.6f

    cmpl-float v1, p0, v0

    const v2, -0xd3eb2

    if-lez v1, :cond_0

    sub-float/2addr p0, v0

    const/high16 v0, 0x3e800000    # 0.25f

    div-float/2addr p0, v0

    const/high16 v0, 0x3f800000    # 1.0f

    .line 464
    invoke-static {v0, p0}, Ljava/lang/Math;->min(FF)F

    move-result p0

    const v0, -0x8126a9

    invoke-static {v2, v0, p0}, Lru/stalker/anomaly/SettingsWidgets;->mix(IIF)I

    move-result p0

    return p0

    :cond_0
    const v0, 0x3e99999a    # 0.3f

    cmpl-float v1, p0, v0

    const v3, -0x1aafc6

    if-lez v1, :cond_1

    sub-float/2addr p0, v0

    div-float/2addr p0, v0

    .line 465
    invoke-static {v3, v2, p0}, Lru/stalker/anomaly/SettingsWidgets;->mix(IIF)I

    move-result p0

    return p0

    :cond_1
    return v3
.end method

.method private icon(Landroid/graphics/Canvas;IFFFI)V
    .locals 10

    const/high16 v2, 0x40000000    # 2.0f

    div-float v7, p5, v2

    .line 855
    iget-object v2, p0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    move/from16 v4, p6

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setColor(I)V

    .line 856
    iget-object v2, p0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    const/high16 v4, 0x3fc00000    # 1.5f

    iget v5, p0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float/2addr v5, v4

    invoke-virtual {v2, v5}, Landroid/graphics/Paint;->setStrokeWidth(F)V

    .line 857
    iget-object v2, p0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Cap;->ROUND:Landroid/graphics/Paint$Cap;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    .line 858
    iget-object v2, p0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Join;->ROUND:Landroid/graphics/Paint$Join;

    invoke-virtual {v2, v4}, Landroid/graphics/Paint;->setStrokeJoin(Landroid/graphics/Paint$Join;)V

    .line 859
    iget-object v2, p0, Lru/stalker/anomaly/SquadHud;->path:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->reset()V

    if-eqz p2, :cond_4

    const/4 v2, 0x0

    const/4 v4, 0x1

    if-eq p2, v4, :cond_1

    const/4 v4, 0x2

    if-eq p2, v4, :cond_0

    .line 895
    iget-object v1, p0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const v1, 0x3f2e147b    # 0.68f

    mul-float/2addr v1, v7

    .line 896
    iget-object v2, p0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p3, p4, v1, v2}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    sub-float v2, p4, v7

    const v1, 0x3eb33333    # 0.35f

    mul-float v8, v7, v1

    sub-float v4, p4, v8

    .line 897
    iget-object v5, p0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    move v3, p3

    move-object v0, p1

    move v1, p3

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-float v2, p4, v8

    add-float v4, p4, v7

    .line 898
    iget-object v5, p0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    sub-float v1, p3, v7

    sub-float v3, p3, v8

    .line 899
    iget-object v5, p0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    move v4, p4

    move v2, p4

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-float v1, p3, v8

    add-float v3, p3, v7

    .line 900
    iget-object v5, p0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 901
    iget-object v1, p0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    const v1, 0x3fb33333    # 1.4f

    .line 902
    iget v2, p0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float/2addr v2, v1

    iget-object v1, p0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, p3, p4, v2, v1}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    goto/16 :goto_3

    .line 884
    :cond_0
    iget-object v1, p0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    sget-object v3, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v3}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    move v8, v2

    :goto_0
    const/4 v1, 0x4

    if-ge v8, v1, :cond_5

    .line 886
    invoke-virtual {p1}, Landroid/graphics/Canvas;->save()I

    mul-int/lit8 v1, v8, 0x5a

    int-to-float v1, v1

    .line 887
    invoke-virtual {p1, v1, p3, p4}, Landroid/graphics/Canvas;->rotate(FFF)V

    sub-float v2, p4, v7

    const/high16 v1, 0x3e800000    # 0.25f

    mul-float/2addr v1, v7

    sub-float v4, p4, v1

    .line 888
    iget-object v5, p0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    move v3, p3

    move-object v0, p1

    move v1, p3

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    const v0, 0x3e99999a    # 0.3f

    mul-float v9, v7, v0

    sub-float v1, p3, v9

    const v0, 0x3f0ccccd    # 0.55f

    mul-float/2addr v0, v7

    sub-float v2, p4, v0

    .line 889
    iget-object v5, p0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    move-object v0, p1

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    add-float v1, p3, v9

    .line 890
    iget-object v5, p0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    .line 891
    invoke-virtual {p1}, Landroid/graphics/Canvas;->restore()V

    add-int/lit8 v8, v8, 0x1

    goto :goto_0

    .line 872
    :cond_1
    iget-object v3, p0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    sget-object v4, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v3, v4}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    :goto_1
    const/16 v3, 0x8

    if-ge v2, v3, :cond_3

    int-to-double v3, v2

    const-wide v8, 0x400921fb54442d18L    # Math.PI

    mul-double/2addr v3, v8

    const-wide/high16 v8, 0x4010000000000000L    # 4.0

    div-double/2addr v3, v8

    const-wide v8, 0x3fd921fb54442d18L    # 0.39269908169872414

    add-double/2addr v3, v8

    .line 875
    invoke-static {v3, v4}, Ljava/lang/Math;->cos(D)D

    move-result-wide v8

    double-to-float v5, v8

    mul-float/2addr v5, v7

    add-float/2addr v5, p3

    invoke-static {v3, v4}, Ljava/lang/Math;->sin(D)D

    move-result-wide v3

    double-to-float v3, v3

    mul-float/2addr v3, v7

    add-float/2addr v3, p4

    if-nez v2, :cond_2

    .line 876
    iget-object v4, p0, Lru/stalker/anomaly/SquadHud;->path:Landroid/graphics/Path;

    invoke-virtual {v4, v5, v3}, Landroid/graphics/Path;->moveTo(FF)V

    goto :goto_2

    .line 877
    :cond_2
    iget-object v4, p0, Lru/stalker/anomaly/SquadHud;->path:Landroid/graphics/Path;

    invoke-virtual {v4, v5, v3}, Landroid/graphics/Path;->lineTo(FF)V

    :goto_2
    add-int/lit8 v2, v2, 0x1

    goto :goto_1

    .line 879
    :cond_3
    iget-object v2, p0, Lru/stalker/anomaly/SquadHud;->path:Landroid/graphics/Path;

    invoke-virtual {v2}, Landroid/graphics/Path;->close()V

    .line 880
    iget-object v2, p0, Lru/stalker/anomaly/SquadHud;->path:Landroid/graphics/Path;

    iget-object v3, p0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v2, v3}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    const v2, 0x3ee66666    # 0.45f

    mul-float/2addr v7, v2

    sub-float v1, p3, v7

    add-float v3, p3, v7

    .line 881
    iget-object v5, p0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    move v4, p4

    move-object v0, p1

    move v2, p4

    invoke-virtual/range {v0 .. v5}, Landroid/graphics/Canvas;->drawLine(FFFFLandroid/graphics/Paint;)V

    goto :goto_3

    .line 862
    :cond_4
    iget-object v1, p0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    sget-object v2, Landroid/graphics/Paint$Style;->STROKE:Landroid/graphics/Paint$Style;

    invoke-virtual {v1, v2}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 863
    iget-object v1, p0, Lru/stalker/anomaly/SquadHud;->path:Landroid/graphics/Path;

    const v2, 0x3f4ccccd    # 0.8f

    mul-float/2addr v2, v7

    sub-float v4, p3, v2

    const v5, 0x3dcccccd    # 0.1f

    mul-float/2addr v5, v7

    add-float/2addr v5, p4

    invoke-virtual {v1, v4, v5}, Landroid/graphics/Path;->moveTo(FF)V

    .line 864
    iget-object v1, p0, Lru/stalker/anomaly/SquadHud;->path:Landroid/graphics/Path;

    const v6, 0x3f333333    # 0.7f

    mul-float/2addr v6, v7

    sub-float v6, p4, v6

    invoke-virtual {v1, p3, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 865
    iget-object v1, p0, Lru/stalker/anomaly/SquadHud;->path:Landroid/graphics/Path;

    add-float/2addr v2, p3

    invoke-virtual {v1, v2, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 866
    iget-object v1, p0, Lru/stalker/anomaly/SquadHud;->path:Landroid/graphics/Path;

    const v6, 0x3f666666    # 0.9f

    mul-float/2addr v7, v6

    add-float v6, p4, v7

    invoke-virtual {v1, v4, v6}, Landroid/graphics/Path;->moveTo(FF)V

    .line 867
    iget-object v1, p0, Lru/stalker/anomaly/SquadHud;->path:Landroid/graphics/Path;

    invoke-virtual {v1, p3, v5}, Landroid/graphics/Path;->lineTo(FF)V

    .line 868
    iget-object v1, p0, Lru/stalker/anomaly/SquadHud;->path:Landroid/graphics/Path;

    invoke-virtual {v1, v2, v6}, Landroid/graphics/Path;->lineTo(FF)V

    .line 869
    iget-object v1, p0, Lru/stalker/anomaly/SquadHud;->path:Landroid/graphics/Path;

    iget-object v2, p0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    invoke-virtual {p1, v1, v2}, Landroid/graphics/Canvas;->drawPath(Landroid/graphics/Path;Landroid/graphics/Paint;)V

    .line 905
    :cond_5
    :goto_3
    iget-object v0, p0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Style;->FILL:Landroid/graphics/Paint$Style;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStyle(Landroid/graphics/Paint$Style;)V

    .line 906
    iget-object v0, p0, Lru/stalker/anomaly/SquadHud;->paint:Landroid/graphics/Paint;

    sget-object v1, Landroid/graphics/Paint$Cap;->BUTT:Landroid/graphics/Paint$Cap;

    invoke-virtual {v0, v1}, Landroid/graphics/Paint;->setStrokeCap(Landroid/graphics/Paint$Cap;)V

    return-void
.end method

.method private loadFaces(Landroid/content/Context;)V
    .locals 16

    move-object/from16 v0, p0

    const/high16 v1, 0x42080000    # 34.0f

    .line 947
    iget v2, v0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float/2addr v2, v1

    invoke-static {v2}, Ljava/lang/Math;->round(F)I

    move-result v1

    .line 948
    new-instance v2, Landroid/graphics/BitmapFactory$Options;

    invoke-direct {v2}, Landroid/graphics/BitmapFactory$Options;-><init>()V

    const/4 v3, 0x2

    .line 949
    iput v3, v2, Landroid/graphics/BitmapFactory$Options;->inSampleSize:I

    .line 950
    new-instance v4, Landroid/graphics/ColorMatrix;

    invoke-direct {v4}, Landroid/graphics/ColorMatrix;-><init>()V

    const/4 v5, 0x0

    .line 951
    invoke-virtual {v4, v5}, Landroid/graphics/ColorMatrix;->setSaturation(F)V

    .line 952
    new-instance v6, Landroid/graphics/Paint;

    const/4 v7, 0x3

    invoke-direct {v6, v7}, Landroid/graphics/Paint;-><init>(I)V

    .line 953
    new-instance v8, Landroid/graphics/ColorMatrixColorFilter;

    invoke-direct {v8, v4}, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V

    invoke-virtual {v6, v8}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    const/16 v4, 0x96

    .line 954
    invoke-virtual {v6, v4}, Landroid/graphics/Paint;->setAlpha(I)V

    const/4 v4, 0x0

    :goto_0
    const/4 v8, 0x4

    if-ge v4, v8, :cond_2

    .line 957
    :try_start_0
    invoke-virtual/range {p1 .. p1}, Landroid/content/Context;->getResources()Landroid/content/res/Resources;

    move-result-object v8

    sget-object v9, Lru/stalker/anomaly/SquadHud;->FACE_RES:[I

    aget v9, v9, v4

    invoke-static {v8, v9, v2}, Landroid/graphics/BitmapFactory;->decodeResource(Landroid/content/res/Resources;ILandroid/graphics/BitmapFactory$Options;)Landroid/graphics/Bitmap;

    move-result-object v8

    if-nez v8, :cond_0

    goto/16 :goto_1

    .line 959
    :cond_0
    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v9

    int-to-float v9, v9

    const v10, 0x3ee147ae    # 0.44f

    mul-float/2addr v9, v10

    invoke-static {v9}, Ljava/lang/Math;->round(F)I

    move-result v9

    .line 960
    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v10

    sub-int/2addr v10, v9

    div-int/2addr v10, v3

    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v11

    int-to-float v11, v11

    const v12, 0x3d75c28f    # 0.06f

    mul-float/2addr v11, v12

    invoke-static {v11}, Ljava/lang/Math;->round(F)I

    move-result v11

    .line 961
    invoke-virtual {v8}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v12

    sub-int/2addr v12, v11

    invoke-static {v9, v12}, Ljava/lang/Math;->min(II)I

    move-result v12

    invoke-static {v8, v10, v11, v9, v12}, Landroid/graphics/Bitmap;->createBitmap(Landroid/graphics/Bitmap;IIII)Landroid/graphics/Bitmap;

    move-result-object v9

    .line 962
    sget-object v10, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v1, v10}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v10

    .line 963
    new-instance v11, Landroid/graphics/Canvas;

    invoke-direct {v11, v10}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    .line 964
    new-instance v12, Landroid/graphics/Paint;

    invoke-direct {v12, v7}, Landroid/graphics/Paint;-><init>(I)V

    .line 965
    new-instance v13, Landroid/graphics/BitmapShader;

    sget-object v14, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    sget-object v15, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {v13, v9, v14, v15}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    .line 966
    new-instance v14, Landroid/graphics/Matrix;

    invoke-direct {v14}, Landroid/graphics/Matrix;-><init>()V

    int-to-float v15, v1

    .line 967
    invoke-virtual {v9}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v3

    int-to-float v3, v3

    div-float v3, v15, v3

    invoke-virtual {v9}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v7

    int-to-float v7, v7

    div-float v7, v15, v7

    invoke-virtual {v14, v3, v7}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 968
    invoke-virtual {v13, v14}, Landroid/graphics/BitmapShader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 969
    invoke-virtual {v12, v13}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    const/high16 v3, 0x40000000    # 2.0f

    div-float/2addr v15, v3

    .line 970
    invoke-virtual {v11, v15, v15, v15, v12}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 971
    iget-object v3, v0, Lru/stalker/anomaly/SquadHud;->faces:[Landroid/graphics/Bitmap;

    aput-object v10, v3, v4

    .line 972
    sget-object v3, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v1, v1, v3}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v3

    .line 973
    new-instance v7, Landroid/graphics/Canvas;

    invoke-direct {v7, v3}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    invoke-virtual {v7, v10, v5, v5, v6}, Landroid/graphics/Canvas;->drawBitmap(Landroid/graphics/Bitmap;FFLandroid/graphics/Paint;)V

    .line 974
    iget-object v7, v0, Lru/stalker/anomaly/SquadHud;->greyFaces:[Landroid/graphics/Bitmap;

    aput-object v3, v7, v4

    if-eq v9, v8, :cond_1

    .line 975
    invoke-virtual {v9}, Landroid/graphics/Bitmap;->recycle()V

    .line 976
    :cond_1
    invoke-virtual {v8}, Landroid/graphics/Bitmap;->recycle()V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    :catchall_0
    :goto_1
    add-int/lit8 v4, v4, 0x1

    const/4 v3, 0x2

    const/4 v7, 0x3

    goto/16 :goto_0

    :cond_2
    return-void
.end method

.method private static parse(Ljava/lang/String;I)I
    .locals 0

    .line 278
    :try_start_0
    invoke-virtual {p0}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object p0

    invoke-static {p0}, Ljava/lang/Integer;->parseInt(Ljava/lang/String;)I

    move-result p0
    :try_end_0
    .catch Ljava/lang/Exception; {:try_start_0 .. :try_end_0} :catch_0

    return p0

    :catch_0
    return p1
.end method

.method private place()V
    .locals 10

    .line 361
    invoke-virtual {p0}, Lru/stalker/anomaly/SquadHud;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    if-eqz v0, :cond_1

    .line 362
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v1

    if-nez v1, :cond_0

    goto :goto_0

    .line 363
    :cond_0
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v1

    int-to-float v1, v1

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    int-to-float v0, v0

    invoke-virtual {p0}, Lru/stalker/anomaly/SquadHud;->getMeasuredWidth()I

    move-result v2

    int-to-float v2, v2

    invoke-virtual {p0}, Lru/stalker/anomaly/SquadHud;->getMeasuredHeight()I

    move-result v3

    int-to-float v3, v3

    .line 364
    iget v4, p0, Lru/stalker/anomaly/SquadHud;->posX:F

    mul-float/2addr v4, v1

    const/high16 v5, 0x40000000    # 2.0f

    div-float v6, v2, v5

    sub-float/2addr v4, v6

    iget v6, p0, Lru/stalker/anomaly/SquadHud;->posY:F

    mul-float/2addr v6, v0

    .line 365
    iget v7, p0, Lru/stalker/anomaly/SquadHud;->d:F

    const/high16 v8, 0x40800000    # 4.0f

    mul-float v9, v7, v8

    sub-float/2addr v1, v2

    mul-float/2addr v7, v8

    sub-float/2addr v1, v7

    invoke-static {v1, v4}, Ljava/lang/Math;->min(FF)F

    move-result v1

    invoke-static {v9, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    invoke-virtual {p0}, Lru/stalker/anomaly/SquadHud;->getLeft()I

    move-result v2

    int-to-float v2, v2

    sub-float/2addr v1, v2

    invoke-virtual {p0, v1}, Lru/stalker/anomaly/SquadHud;->setTranslationX(F)V

    .line 366
    iget v1, p0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float v2, v1, v5

    sub-float/2addr v0, v3

    mul-float/2addr v1, v5

    sub-float/2addr v0, v1

    invoke-static {v0, v6}, Ljava/lang/Math;->min(FF)F

    move-result v0

    invoke-static {v2, v0}, Ljava/lang/Math;->max(FF)F

    move-result v0

    invoke-virtual {p0}, Lru/stalker/anomaly/SquadHud;->getTop()I

    move-result v1

    int-to-float v1, v1

    sub-float/2addr v0, v1

    invoke-virtual {p0, v0}, Lru/stalker/anomaly/SquadHud;->setTranslationY(F)V

    :cond_1
    :goto_0
    return-void
.end method

.method private playerFace(Lru/stalker/anomaly/SquadHud$Merc;)Landroid/graphics/Bitmap;
    .locals 9

    .line 915
    sget-object v0, Lru/stalker/anomaly/GameActivity;->coopPortraits:Ljava/util/Map;

    iget-object v1, p1, Lru/stalker/anomaly/SquadHud$Merc;->name:Ljava/lang/String;

    invoke-interface {v0, v1}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v0

    check-cast v0, Ljava/lang/Integer;

    if-nez v0, :cond_0

    const/4 v0, 0x1

    goto :goto_0

    .line 916
    :cond_0
    invoke-virtual {v0}, Ljava/lang/Integer;->intValue()I

    move-result v0

    :goto_0
    mul-int/lit8 v1, v0, 0x2

    .line 917
    iget-boolean v2, p1, Lru/stalker/anomaly/SquadHud$Merc;->dead:Z

    add-int/2addr v1, v2

    .line 918
    iget-object v2, p0, Lru/stalker/anomaly/SquadHud;->playerFaces:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v2, v3}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Landroid/graphics/Bitmap;

    if-eqz v2, :cond_1

    return-object v2

    :cond_1
    const/4 v2, 0x0

    .line 921
    :try_start_0
    invoke-virtual {p0}, Lru/stalker/anomaly/SquadHud;->getContext()Landroid/content/Context;

    move-result-object v3

    invoke-static {v3, v0}, Lru/stalker/anomaly/SocialArt;->avatar(Landroid/content/Context;I)Landroid/graphics/Bitmap;

    move-result-object v0

    if-nez v0, :cond_2

    return-object v2

    .line 923
    :cond_2
    iget v3, p0, Lru/stalker/anomaly/SquadHud;->d:F

    const/high16 v4, 0x42080000    # 34.0f

    mul-float/2addr v3, v4

    invoke-static {v3}, Ljava/lang/Math;->round(F)I

    move-result v3

    .line 924
    sget-object v4, Landroid/graphics/Bitmap$Config;->ARGB_8888:Landroid/graphics/Bitmap$Config;

    invoke-static {v3, v3, v4}, Landroid/graphics/Bitmap;->createBitmap(IILandroid/graphics/Bitmap$Config;)Landroid/graphics/Bitmap;

    move-result-object v4

    .line 925
    new-instance v5, Landroid/graphics/Paint;

    const/4 v6, 0x3

    invoke-direct {v5, v6}, Landroid/graphics/Paint;-><init>(I)V

    .line 926
    new-instance v6, Landroid/graphics/BitmapShader;

    sget-object v7, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    sget-object v8, Landroid/graphics/Shader$TileMode;->CLAMP:Landroid/graphics/Shader$TileMode;

    invoke-direct {v6, v0, v7, v8}, Landroid/graphics/BitmapShader;-><init>(Landroid/graphics/Bitmap;Landroid/graphics/Shader$TileMode;Landroid/graphics/Shader$TileMode;)V

    .line 927
    new-instance v7, Landroid/graphics/Matrix;

    invoke-direct {v7}, Landroid/graphics/Matrix;-><init>()V

    int-to-float v3, v3

    .line 928
    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getWidth()I

    move-result v8

    invoke-virtual {v0}, Landroid/graphics/Bitmap;->getHeight()I

    move-result v0

    invoke-static {v8, v0}, Ljava/lang/Math;->min(II)I

    move-result v0

    int-to-float v0, v0

    div-float v0, v3, v0

    .line 929
    invoke-virtual {v7, v0, v0}, Landroid/graphics/Matrix;->setScale(FF)V

    .line 930
    invoke-virtual {v6, v7}, Landroid/graphics/BitmapShader;->setLocalMatrix(Landroid/graphics/Matrix;)V

    .line 931
    invoke-virtual {v5, v6}, Landroid/graphics/Paint;->setShader(Landroid/graphics/Shader;)Landroid/graphics/Shader;

    .line 932
    iget-boolean p1, p1, Lru/stalker/anomaly/SquadHud$Merc;->dead:Z

    if-eqz p1, :cond_3

    .line 933
    new-instance p1, Landroid/graphics/ColorMatrix;

    invoke-direct {p1}, Landroid/graphics/ColorMatrix;-><init>()V

    const/4 v0, 0x0

    .line 934
    invoke-virtual {p1, v0}, Landroid/graphics/ColorMatrix;->setSaturation(F)V

    .line 935
    new-instance v0, Landroid/graphics/ColorMatrixColorFilter;

    invoke-direct {v0, p1}, Landroid/graphics/ColorMatrixColorFilter;-><init>(Landroid/graphics/ColorMatrix;)V

    invoke-virtual {v5, v0}, Landroid/graphics/Paint;->setColorFilter(Landroid/graphics/ColorFilter;)Landroid/graphics/ColorFilter;

    const/16 p1, 0x96

    .line 936
    invoke-virtual {v5, p1}, Landroid/graphics/Paint;->setAlpha(I)V

    .line 938
    :cond_3
    new-instance p1, Landroid/graphics/Canvas;

    invoke-direct {p1, v4}, Landroid/graphics/Canvas;-><init>(Landroid/graphics/Bitmap;)V

    const/high16 v0, 0x40000000    # 2.0f

    div-float/2addr v3, v0

    invoke-virtual {p1, v3, v3, v3, v5}, Landroid/graphics/Canvas;->drawCircle(FFFLandroid/graphics/Paint;)V

    .line 939
    iget-object p1, p0, Lru/stalker/anomaly/SquadHud;->playerFaces:Ljava/util/Map;

    invoke-static {v1}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v0

    invoke-interface {p1, v0, v4}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    return-object v4

    :catchall_0
    return-object v2
.end method

.method private rows()I
    .locals 2

    .line 316
    iget-object v0, p0, Lru/stalker/anomaly/SquadHud;->mercs:Ljava/util/Map;

    invoke-interface {v0}, Ljava/util/Map;->size()I

    move-result v0

    invoke-direct {p0}, Lru/stalker/anomaly/SquadHud;->cols()I

    move-result v1

    add-int/2addr v0, v1

    add-int/lit8 v0, v0, -0x1

    invoke-direct {p0}, Lru/stalker/anomaly/SquadHud;->cols()I

    move-result v1

    div-int/2addr v0, v1

    return v0
.end method

.method private update()V
    .locals 20

    move-object/from16 v0, p0

    .line 175
    const-string v1, "\n"

    const-string v2, ""

    const/4 v3, 0x2

    const/4 v4, 0x1

    const/4 v5, 0x0

    .line 177
    :try_start_0
    invoke-static {}, Lru/stalker/anomaly/GameActivity;->nativeCursorVisible()Z

    move-result v6

    .line 178
    invoke-static {}, Lru/stalker/anomaly/GameActivity;->nativeMenuState()I

    move-result v7

    if-nez v6, :cond_0

    and-int/lit8 v6, v7, 0x2

    if-eqz v6, :cond_0

    .line 179
    iget-object v6, v0, Lru/stalker/anomaly/SquadHud;->gate:Lru/stalker/anomaly/SquadHud$Gate;

    invoke-interface {v6}, Lru/stalker/anomaly/SquadHud$Gate;->open()Z

    move-result v6

    if-eqz v6, :cond_0

    move v6, v4

    goto :goto_0

    :cond_0
    move v6, v5

    :goto_0
    if-eqz v6, :cond_3

    .line 181
    invoke-static {}, Lru/stalker/anomaly/GameActivity;->mercStatus()Ljava/lang/String;

    move-result-object v7
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    .line 182
    :try_start_1
    invoke-static {}, Lru/stalker/anomaly/GameActivity;->coopStatus()Ljava/lang/String;

    move-result-object v8

    if-eqz v8, :cond_4

    .line 183
    invoke-virtual {v8}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-nez v9, :cond_4

    if-eqz v7, :cond_2

    invoke-virtual {v7}, Ljava/lang/String;->isEmpty()Z

    move-result v9

    if-eqz v9, :cond_1

    goto :goto_1

    :cond_1
    new-instance v9, Ljava/lang/StringBuilder;

    invoke-direct {v9}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v9, v7}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9, v1}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v9}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v9

    goto :goto_2

    :cond_2
    :goto_1
    move-object v9, v2

    :goto_2
    new-instance v10, Ljava/lang/StringBuilder;

    invoke-direct {v10}, Ljava/lang/StringBuilder;-><init>()V

    invoke-virtual {v10, v9}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10, v8}, Ljava/lang/StringBuilder;->append(Ljava/lang/String;)Ljava/lang/StringBuilder;

    invoke-virtual {v10}, Ljava/lang/StringBuilder;->toString()Ljava/lang/String;

    move-result-object v7
    :try_end_1
    .catchall {:try_start_1 .. :try_end_1} :catchall_1

    goto :goto_3

    :cond_3
    move-object v7, v2

    goto :goto_3

    :catchall_0
    move-object v7, v2

    :catchall_1
    move v6, v5

    :cond_4
    :goto_3
    if-nez v7, :cond_5

    goto :goto_4

    :cond_5
    move-object v2, v7

    .line 189
    :goto_4
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v7

    .line 190
    new-instance v9, Ljava/util/ArrayList;

    invoke-direct {v9}, Ljava/util/ArrayList;-><init>()V

    .line 191
    invoke-virtual {v2}, Ljava/lang/String;->isEmpty()Z

    move-result v10

    if-nez v10, :cond_13

    .line 192
    invoke-virtual {v2, v1}, Ljava/lang/String;->split(Ljava/lang/String;)[Ljava/lang/String;

    move-result-object v1

    array-length v2, v1

    move v10, v5

    :goto_5
    if-ge v10, v2, :cond_13

    aget-object v12, v1, v10

    .line 193
    const-string v13, "#"

    invoke-virtual {v12, v13}, Ljava/lang/String;->startsWith(Ljava/lang/String;)Z

    move-result v13

    const-string v14, "\\|"

    move/from16 v16, v3

    const/4 v3, 0x5

    const/4 v11, 0x4

    const/16 v17, 0x3

    const/4 v15, -0x1

    if-eqz v13, :cond_8

    .line 194
    invoke-virtual {v12, v14, v15}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v12

    .line 195
    array-length v13, v12

    if-lt v13, v3, :cond_12

    .line 196
    aget-object v3, v12, v16

    invoke-static {v3, v15}, Lru/stalker/anomaly/SquadHud;->parse(Ljava/lang/String;I)I

    move-result v3

    .line 197
    iget v13, v0, Lru/stalker/anomaly/SquadHud;->modeSeq:I

    if-ne v3, v13, :cond_6

    iget-wide v13, v0, Lru/stalker/anomaly/SquadHud;->sentAt:J

    sub-long v13, v7, v13

    const-wide/16 v18, 0x5dc

    cmp-long v13, v13, v18

    if-lez v13, :cond_7

    .line 198
    :cond_6
    aget-object v13, v12, v4

    invoke-static {v13, v5}, Lru/stalker/anomaly/SquadHud;->parse(Ljava/lang/String;I)I

    move-result v13

    iput v13, v0, Lru/stalker/anomaly/SquadHud;->mode:I

    .line 199
    iput v3, v0, Lru/stalker/anomaly/SquadHud;->modeSeq:I

    .line 201
    :cond_7
    aget-object v3, v12, v17

    invoke-static {v3, v15}, Lru/stalker/anomaly/SquadHud;->parse(Ljava/lang/String;I)I

    move-result v3

    iput v3, v0, Lru/stalker/anomaly/SquadHud;->targetDist:I

    .line 202
    aget-object v3, v12, v11

    invoke-static {v3, v5}, Lru/stalker/anomaly/SquadHud;->parse(Ljava/lang/String;I)I

    move-result v3

    iput v3, v0, Lru/stalker/anomaly/SquadHud;->targetBearing:I

    goto/16 :goto_9

    .line 206
    :cond_8
    invoke-virtual {v12, v14, v15}, Ljava/lang/String;->split(Ljava/lang/String;I)[Ljava/lang/String;

    move-result-object v12

    .line 207
    array-length v13, v12

    const/16 v14, 0x8

    if-ge v13, v14, :cond_9

    goto/16 :goto_9

    .line 208
    :cond_9
    aget-object v13, v12, v5

    invoke-static {v13, v15}, Lru/stalker/anomaly/SquadHud;->parse(Ljava/lang/String;I)I

    move-result v13

    if-gez v13, :cond_a

    goto/16 :goto_9

    .line 210
    :cond_a
    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-interface {v9, v14}, Ljava/util/List;->add(Ljava/lang/Object;)Z

    .line 211
    iget-object v14, v0, Lru/stalker/anomaly/SquadHud;->gone:Ljava/util/Set;

    move/from16 v18, v3

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v3

    invoke-interface {v14, v3}, Ljava/util/Set;->contains(Ljava/lang/Object;)Z

    move-result v3

    if-eqz v3, :cond_b

    goto/16 :goto_9

    .line 212
    :cond_b
    iget-object v3, v0, Lru/stalker/anomaly/SquadHud;->mercs:Ljava/util/Map;

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-interface {v3, v14}, Ljava/util/Map;->get(Ljava/lang/Object;)Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/anomaly/SquadHud$Merc;

    const/high16 v19, 0x447a0000    # 1000.0f

    const/16 v14, 0x3e8

    if-nez v3, :cond_c

    .line 214
    new-instance v3, Lru/stalker/anomaly/SquadHud$Merc;

    const/4 v15, 0x0

    invoke-direct {v3, v15}, Lru/stalker/anomaly/SquadHud$Merc;-><init>(Lru/stalker/anomaly/SquadHud-IA;)V

    .line 215
    iput v13, v3, Lru/stalker/anomaly/SquadHud$Merc;->id:I

    .line 216
    iput-wide v7, v3, Lru/stalker/anomaly/SquadHud$Merc;->bornAt:J

    .line 217
    aget-object v15, v12, v16

    invoke-static {v15, v14}, Lru/stalker/anomaly/SquadHud;->parse(Ljava/lang/String;I)I

    move-result v15

    int-to-float v15, v15

    div-float v15, v15, v19

    iput v15, v3, Lru/stalker/anomaly/SquadHud$Merc;->ghost:F

    iput v15, v3, Lru/stalker/anomaly/SquadHud$Merc;->shown:F

    iput v15, v3, Lru/stalker/anomaly/SquadHud$Merc;->hp:F

    .line 218
    aget-object v15, v12, v18

    invoke-static {v15, v5}, Lru/stalker/anomaly/SquadHud;->parse(Ljava/lang/String;I)I

    move-result v15

    int-to-float v15, v15

    iput v15, v3, Lru/stalker/anomaly/SquadHud$Merc;->bearingShown:F

    .line 219
    iget-object v15, v0, Lru/stalker/anomaly/SquadHud;->mercs:Ljava/util/Map;

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v14

    invoke-interface {v15, v14, v3}, Ljava/util/Map;->put(Ljava/lang/Object;Ljava/lang/Object;)Ljava/lang/Object;

    .line 221
    :cond_c
    aget-object v14, v12, v4

    invoke-static {v14, v4}, Lru/stalker/anomaly/SquadHud;->parse(Ljava/lang/String;I)I

    move-result v14

    if-ne v14, v11, :cond_d

    move v15, v4

    goto :goto_6

    :cond_d
    move v15, v5

    .line 222
    :goto_6
    iput-boolean v15, v3, Lru/stalker/anomaly/SquadHud$Merc;->player:Z

    .line 223
    iget-boolean v15, v3, Lru/stalker/anomaly/SquadHud$Merc;->player:Z

    if-eqz v15, :cond_e

    move v14, v5

    move/from16 v15, v17

    goto :goto_7

    :cond_e
    move/from16 v15, v17

    invoke-static {v15, v14}, Ljava/lang/Math;->min(II)I

    move-result v14

    invoke-static {v5, v14}, Ljava/lang/Math;->max(II)I

    move-result v14

    :goto_7
    iput v14, v3, Lru/stalker/anomaly/SquadHud$Merc;->type:I

    .line 224
    aget-object v14, v12, v16

    move/from16 v17, v11

    const/16 v11, 0x3e8

    invoke-static {v14, v11}, Lru/stalker/anomaly/SquadHud;->parse(Ljava/lang/String;I)I

    move-result v11

    int-to-float v11, v11

    div-float v11, v11, v19

    .line 225
    aget-object v14, v12, v15

    invoke-static {v14, v5}, Lru/stalker/anomaly/SquadHud;->parse(Ljava/lang/String;I)I

    move-result v14

    iput v14, v3, Lru/stalker/anomaly/SquadHud$Merc;->flags:I

    .line 226
    aget-object v14, v12, v17

    const/4 v15, -0x1

    invoke-static {v14, v15}, Lru/stalker/anomaly/SquadHud;->parse(Ljava/lang/String;I)I

    move-result v14

    iput v14, v3, Lru/stalker/anomaly/SquadHud$Merc;->dist:I

    .line 227
    aget-object v14, v12, v18

    invoke-static {v14, v5}, Lru/stalker/anomaly/SquadHud;->parse(Ljava/lang/String;I)I

    move-result v14

    iput v14, v3, Lru/stalker/anomaly/SquadHud$Merc;->bearing:I

    const/4 v14, 0x6

    .line 228
    aget-object v14, v12, v14

    invoke-virtual {v14}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v14

    iput-object v14, v3, Lru/stalker/anomaly/SquadHud$Merc;->name:Ljava/lang/String;

    const/4 v14, 0x7

    .line 229
    aget-object v12, v12, v14

    invoke-virtual {v12}, Ljava/lang/String;->trim()Ljava/lang/String;

    move-result-object v12

    iput-object v12, v3, Lru/stalker/anomaly/SquadHud$Merc;->weapon:Ljava/lang/String;

    .line 230
    iget v12, v3, Lru/stalker/anomaly/SquadHud$Merc;->flags:I

    and-int/lit8 v12, v12, 0x4

    if-eqz v12, :cond_f

    .line 231
    iget-boolean v12, v3, Lru/stalker/anomaly/SquadHud$Merc;->dead:Z

    if-nez v12, :cond_f

    .line 232
    iput-boolean v4, v3, Lru/stalker/anomaly/SquadHud$Merc;->dead:Z

    .line 233
    iput-wide v7, v3, Lru/stalker/anomaly/SquadHud$Merc;->deadAt:J

    .line 234
    iput-wide v7, v3, Lru/stalker/anomaly/SquadHud$Merc;->hitAt:J

    .line 235
    iget v11, v3, Lru/stalker/anomaly/SquadHud$Merc;->ghost:F

    iget v12, v3, Lru/stalker/anomaly/SquadHud$Merc;->shown:F

    invoke-static {v11, v12}, Ljava/lang/Math;->max(FF)F

    move-result v11

    iput v11, v3, Lru/stalker/anomaly/SquadHud$Merc;->ghost:F

    const-wide/16 v11, 0x12c

    add-long/2addr v11, v7

    .line 236
    iput-wide v11, v3, Lru/stalker/anomaly/SquadHud$Merc;->ghostHold:J

    const/4 v11, 0x0

    .line 239
    :cond_f
    iget v12, v3, Lru/stalker/anomaly/SquadHud$Merc;->hp:F

    const v14, 0x3b83126f    # 0.004f

    sub-float/2addr v12, v14

    cmpg-float v12, v11, v12

    if-gez v12, :cond_10

    .line 240
    iget v12, v3, Lru/stalker/anomaly/SquadHud$Merc;->ghost:F

    iget v14, v3, Lru/stalker/anomaly/SquadHud$Merc;->shown:F

    invoke-static {v12, v14}, Ljava/lang/Math;->max(FF)F

    move-result v12

    iput v12, v3, Lru/stalker/anomaly/SquadHud$Merc;->ghost:F

    const-wide/16 v14, 0x1c2

    add-long/2addr v14, v7

    .line 241
    iput-wide v14, v3, Lru/stalker/anomaly/SquadHud$Merc;->ghostHold:J

    .line 242
    iput-wide v7, v3, Lru/stalker/anomaly/SquadHud$Merc;->hitAt:J

    goto :goto_8

    .line 243
    :cond_10
    iget v12, v3, Lru/stalker/anomaly/SquadHud$Merc;->hp:F

    const v14, 0x3c23d70a    # 0.01f

    add-float/2addr v12, v14

    cmpl-float v12, v11, v12

    if-lez v12, :cond_11

    iget-boolean v12, v3, Lru/stalker/anomaly/SquadHud$Merc;->dead:Z

    if-nez v12, :cond_11

    .line 244
    iput-wide v7, v3, Lru/stalker/anomaly/SquadHud$Merc;->healAt:J

    .line 246
    :cond_11
    :goto_8
    iput v11, v3, Lru/stalker/anomaly/SquadHud$Merc;->hp:F

    .line 247
    iget-boolean v11, v3, Lru/stalker/anomaly/SquadHud$Merc;->dead:Z

    if-eqz v11, :cond_12

    iget-wide v11, v3, Lru/stalker/anomaly/SquadHud$Merc;->deadAt:J

    sub-long v11, v7, v11

    const-wide/16 v14, 0x1770

    cmp-long v3, v11, v14

    if-lez v3, :cond_12

    .line 248
    iget-object v3, v0, Lru/stalker/anomaly/SquadHud;->mercs:Ljava/util/Map;

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v3, v11}, Ljava/util/Map;->remove(Ljava/lang/Object;)Ljava/lang/Object;

    .line 249
    iget-object v3, v0, Lru/stalker/anomaly/SquadHud;->gone:Ljava/util/Set;

    invoke-static {v13}, Ljava/lang/Integer;->valueOf(I)Ljava/lang/Integer;

    move-result-object v11

    invoke-interface {v3, v11}, Ljava/util/Set;->add(Ljava/lang/Object;)Z

    :cond_12
    :goto_9
    add-int/lit8 v10, v10, 0x1

    move/from16 v3, v16

    goto/16 :goto_5

    .line 253
    :cond_13
    iget-object v1, v0, Lru/stalker/anomaly/SquadHud;->mercs:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->entrySet()Ljava/util/Set;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Set;->iterator()Ljava/util/Iterator;

    move-result-object v1

    :cond_14
    :goto_a
    invoke-interface {v1}, Ljava/util/Iterator;->hasNext()Z

    move-result v2

    if-eqz v2, :cond_15

    .line 254
    invoke-interface {v1}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v2

    check-cast v2, Ljava/util/Map$Entry;

    invoke-interface {v2}, Ljava/util/Map$Entry;->getKey()Ljava/lang/Object;

    move-result-object v2

    invoke-interface {v9, v2}, Ljava/util/List;->contains(Ljava/lang/Object;)Z

    move-result v2

    if-nez v2, :cond_14

    invoke-interface {v1}, Ljava/util/Iterator;->remove()V

    goto :goto_a

    .line 255
    :cond_15
    iget-object v1, v0, Lru/stalker/anomaly/SquadHud;->gone:Ljava/util/Set;

    invoke-interface {v1, v9}, Ljava/util/Set;->retainAll(Ljava/util/Collection;)Z

    if-eqz v6, :cond_16

    .line 256
    iget-object v1, v0, Lru/stalker/anomaly/SquadHud;->mercs:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-nez v1, :cond_16

    iget-object v1, v0, Lru/stalker/anomaly/SquadHud;->prefs:Landroid/content/SharedPreferences;

    const-string v2, "squad_hud"

    invoke-interface {v1, v2, v4}, Landroid/content/SharedPreferences;->getBoolean(Ljava/lang/String;Z)Z

    move-result v1

    if-eqz v1, :cond_16

    goto :goto_b

    :cond_16
    move v4, v5

    .line 257
    :goto_b
    iget-boolean v1, v0, Lru/stalker/anomaly/SquadHud;->open:Z

    if-eq v4, v1, :cond_18

    .line 258
    iput-boolean v4, v0, Lru/stalker/anomaly/SquadHud;->open:Z

    .line 259
    invoke-virtual {v0}, Lru/stalker/anomaly/SquadHud;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->cancel()V

    if-eqz v4, :cond_17

    .line 261
    invoke-virtual {v0, v5}, Lru/stalker/anomaly/SquadHud;->setVisibility(I)V

    const/4 v1, 0x0

    .line 262
    invoke-virtual {v0, v1}, Lru/stalker/anomaly/SquadHud;->setAlpha(F)V

    .line 263
    invoke-virtual {v0}, Lru/stalker/anomaly/SquadHud;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const-wide/16 v2, 0xdc

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->start()V

    goto :goto_c

    :cond_17
    const/4 v1, 0x0

    .line 265
    invoke-virtual {v0}, Lru/stalker/anomaly/SquadHud;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v2

    invoke-virtual {v2, v1}, Landroid/view/ViewPropertyAnimator;->alpha(F)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    const-wide/16 v2, 0xa0

    invoke-virtual {v1, v2, v3}, Landroid/view/ViewPropertyAnimator;->setDuration(J)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    new-instance v2, Lru/stalker/anomaly/SquadHud$$ExternalSyntheticLambda0;

    invoke-direct {v2, v0}, Lru/stalker/anomaly/SquadHud$$ExternalSyntheticLambda0;-><init>(Lru/stalker/anomaly/SquadHud;)V

    invoke-virtual {v1, v2}, Landroid/view/ViewPropertyAnimator;->withEndAction(Ljava/lang/Runnable;)Landroid/view/ViewPropertyAnimator;

    move-result-object v1

    invoke-virtual {v1}, Landroid/view/ViewPropertyAnimator;->start()V

    .line 268
    :cond_18
    :goto_c
    iget-object v1, v0, Lru/stalker/anomaly/SquadHud;->mercs:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    iget v2, v0, Lru/stalker/anomaly/SquadHud;->lastCount:I

    if-ne v1, v2, :cond_19

    iget-boolean v1, v0, Lru/stalker/anomaly/SquadHud;->collapsed:Z

    iget-boolean v2, v0, Lru/stalker/anomaly/SquadHud;->lastCollapsed:Z

    if-eq v1, v2, :cond_1a

    .line 269
    :cond_19
    iget-object v1, v0, Lru/stalker/anomaly/SquadHud;->mercs:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->size()I

    move-result v1

    iput v1, v0, Lru/stalker/anomaly/SquadHud;->lastCount:I

    .line 270
    iget-boolean v1, v0, Lru/stalker/anomaly/SquadHud;->collapsed:Z

    iput-boolean v1, v0, Lru/stalker/anomaly/SquadHud;->lastCollapsed:Z

    .line 271
    invoke-virtual {v0}, Lru/stalker/anomaly/SquadHud;->requestLayout()V

    .line 273
    :cond_1a
    iget-boolean v1, v0, Lru/stalker/anomaly/SquadHud;->open:Z

    if-eqz v1, :cond_1b

    invoke-virtual {v0}, Lru/stalker/anomaly/SquadHud;->invalidate()V

    :cond_1b
    return-void
.end method


# virtual methods
.method synthetic lambda$update$0$ru-stalker-anomaly-SquadHud()V
    .locals 1

    .line 265
    iget-boolean v0, p0, Lru/stalker/anomaly/SquadHud;->open:Z

    if-nez v0, :cond_0

    const/16 v0, 0x8

    invoke-virtual {p0, v0}, Lru/stalker/anomaly/SquadHud;->setVisibility(I)V

    :cond_0
    return-void
.end method

.method protected onDraw(Landroid/graphics/Canvas;)V
    .locals 20

    move-object/from16 v0, p0

    .line 470
    iget-object v1, v0, Lru/stalker/anomaly/SquadHud;->mercs:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->isEmpty()Z

    move-result v1

    if-eqz v1, :cond_0

    return-void

    .line 471
    :cond_0
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v5

    .line 472
    iget-wide v1, v0, Lru/stalker/anomaly/SquadHud;->lastFrame:J

    const-wide/16 v7, 0x0

    cmp-long v3, v1, v7

    if-nez v3, :cond_1

    const v1, 0x3c83126f    # 0.016f

    goto :goto_0

    :cond_1
    sub-long v1, v5, v1

    long-to-float v1, v1

    const/high16 v2, 0x447a0000    # 1000.0f

    div-float/2addr v1, v2

    const v2, 0x3dcccccd    # 0.1f

    invoke-static {v2, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    .line 473
    :goto_0
    iput-wide v5, v0, Lru/stalker/anomaly/SquadHud;->lastFrame:J

    .line 475
    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->mercs:Ljava/util/Map;

    invoke-interface {v2}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v2

    invoke-interface {v2}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v2

    const/4 v10, 0x0

    :cond_2
    :goto_1
    invoke-interface {v2}, Ljava/util/Iterator;->hasNext()Z

    move-result v3

    const/4 v13, 0x2

    if-eqz v3, :cond_d

    invoke-interface {v2}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v3

    check-cast v3, Lru/stalker/anomaly/SquadHud$Merc;

    const/high16 v4, 0x41100000    # 9.0f

    mul-float/2addr v4, v1

    const/high16 v15, 0x3f800000    # 1.0f

    .line 476
    invoke-static {v15, v4}, Ljava/lang/Math;->min(FF)F

    move-result v4

    .line 477
    iget v9, v3, Lru/stalker/anomaly/SquadHud$Merc;->shown:F

    const-wide/16 v17, 0x2bc

    iget v11, v3, Lru/stalker/anomaly/SquadHud$Merc;->hp:F

    iget v12, v3, Lru/stalker/anomaly/SquadHud$Merc;->shown:F

    sub-float/2addr v11, v12

    mul-float/2addr v11, v4

    add-float/2addr v9, v11

    iput v9, v3, Lru/stalker/anomaly/SquadHud$Merc;->shown:F

    .line 478
    iget v4, v3, Lru/stalker/anomaly/SquadHud$Merc;->hp:F

    iget v9, v3, Lru/stalker/anomaly/SquadHud$Merc;->shown:F

    sub-float/2addr v4, v9

    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v4

    const v9, 0x3b03126f    # 0.002f

    cmpg-float v4, v4, v9

    if-gez v4, :cond_3

    iget v4, v3, Lru/stalker/anomaly/SquadHud$Merc;->hp:F

    iput v4, v3, Lru/stalker/anomaly/SquadHud$Merc;->shown:F

    goto :goto_2

    :cond_3
    const/4 v10, 0x1

    .line 480
    :goto_2
    iget-wide v11, v3, Lru/stalker/anomaly/SquadHud$Merc;->ghostHold:J

    cmp-long v4, v5, v11

    if-lez v4, :cond_4

    iget v4, v3, Lru/stalker/anomaly/SquadHud$Merc;->ghost:F

    iget v9, v3, Lru/stalker/anomaly/SquadHud$Merc;->shown:F

    cmpl-float v4, v4, v9

    if-lez v4, :cond_4

    .line 481
    iget v4, v3, Lru/stalker/anomaly/SquadHud$Merc;->shown:F

    iget v9, v3, Lru/stalker/anomaly/SquadHud$Merc;->ghost:F

    const v10, 0x3f0ccccd    # 0.55f

    mul-float/2addr v10, v1

    sub-float/2addr v9, v10

    invoke-static {v4, v9}, Ljava/lang/Math;->max(FF)F

    move-result v4

    iput v4, v3, Lru/stalker/anomaly/SquadHud$Merc;->ghost:F

    const/4 v10, 0x1

    goto :goto_3

    .line 483
    :cond_4
    iget v4, v3, Lru/stalker/anomaly/SquadHud$Merc;->ghost:F

    iget v9, v3, Lru/stalker/anomaly/SquadHud$Merc;->shown:F

    cmpg-float v4, v4, v9

    if-gez v4, :cond_5

    iget v4, v3, Lru/stalker/anomaly/SquadHud$Merc;->shown:F

    iput v4, v3, Lru/stalker/anomaly/SquadHud$Merc;->ghost:F

    .line 484
    :cond_5
    :goto_3
    iget v4, v3, Lru/stalker/anomaly/SquadHud$Merc;->ghost:F

    iget v9, v3, Lru/stalker/anomaly/SquadHud$Merc;->shown:F

    cmpl-float v4, v4, v9

    if-lez v4, :cond_6

    const/4 v10, 0x1

    .line 485
    :cond_6
    iget v4, v3, Lru/stalker/anomaly/SquadHud$Merc;->bearing:I

    int-to-float v4, v4

    iget v9, v3, Lru/stalker/anomaly/SquadHud$Merc;->bearingShown:F

    sub-float/2addr v4, v9

    :goto_4
    const/high16 v9, 0x43340000    # 180.0f

    cmpl-float v9, v4, v9

    const/high16 v11, 0x43b40000    # 360.0f

    if-lez v9, :cond_7

    sub-float/2addr v4, v11

    goto :goto_4

    :cond_7
    :goto_5
    const/high16 v9, -0x3ccc0000    # -180.0f

    cmpg-float v9, v4, v9

    if-gez v9, :cond_8

    add-float/2addr v4, v11

    goto :goto_5

    .line 488
    :cond_8
    invoke-static {v4}, Ljava/lang/Math;->abs(F)F

    move-result v9

    const/high16 v11, 0x3f000000    # 0.5f

    cmpl-float v9, v9, v11

    if-lez v9, :cond_9

    .line 489
    iget v9, v3, Lru/stalker/anomaly/SquadHud$Merc;->bearingShown:F

    const/high16 v10, 0x41200000    # 10.0f

    mul-float/2addr v10, v1

    invoke-static {v15, v10}, Ljava/lang/Math;->min(FF)F

    move-result v10

    mul-float/2addr v4, v10

    add-float/2addr v9, v4

    iput v9, v3, Lru/stalker/anomaly/SquadHud$Merc;->bearingShown:F

    const/4 v10, 0x1

    .line 492
    :cond_9
    iget-wide v11, v3, Lru/stalker/anomaly/SquadHud$Merc;->hitAt:J

    sub-long v11, v5, v11

    cmp-long v4, v11, v17

    if-ltz v4, :cond_a

    iget-wide v11, v3, Lru/stalker/anomaly/SquadHud$Merc;->healAt:J

    sub-long v11, v5, v11

    const-wide/16 v17, 0x384

    cmp-long v4, v11, v17

    if-ltz v4, :cond_a

    iget-wide v11, v3, Lru/stalker/anomaly/SquadHud$Merc;->bornAt:J

    sub-long v11, v5, v11

    const-wide/16 v17, 0x1c2

    cmp-long v4, v11, v17

    if-ltz v4, :cond_a

    iget-boolean v4, v3, Lru/stalker/anomaly/SquadHud$Merc;->dead:Z

    if-eqz v4, :cond_b

    :cond_a
    const/4 v10, 0x1

    .line 493
    :cond_b
    iget-boolean v4, v3, Lru/stalker/anomaly/SquadHud$Merc;->dead:Z

    if-nez v4, :cond_2

    iget v4, v3, Lru/stalker/anomaly/SquadHud$Merc;->flags:I

    and-int/2addr v4, v13

    if-nez v4, :cond_c

    iget v3, v3, Lru/stalker/anomaly/SquadHud$Merc;->hp:F

    const v4, 0x3e99999a    # 0.3f

    cmpg-float v3, v3, v4

    if-gez v3, :cond_2

    :cond_c
    const/4 v10, 0x1

    goto/16 :goto_1

    :cond_d
    const-wide/16 v17, 0x2bc

    .line 495
    invoke-virtual {v0}, Lru/stalker/anomaly/SquadHud;->getWidth()I

    move-result v1

    int-to-float v2, v1

    .line 496
    iget v3, v0, Lru/stalker/anomaly/SquadHud;->pad:F

    move-object/from16 v1, p1

    move-wide v4, v5

    .line 497
    invoke-direct/range {v0 .. v5}, Lru/stalker/anomaly/SquadHud;->drawHead(Landroid/graphics/Canvas;FFJ)V

    move v9, v2

    move v11, v3

    move-wide v5, v4

    .line 498
    iget-boolean v1, v0, Lru/stalker/anomaly/SquadHud;->collapsed:Z

    if-nez v1, :cond_10

    .line 499
    invoke-direct {v0}, Lru/stalker/anomaly/SquadHud;->cols()I

    move-result v12

    int-to-float v1, v12

    .line 500
    iget v2, v0, Lru/stalker/anomaly/SquadHud;->cardW:F

    mul-float/2addr v1, v2

    add-int/lit8 v2, v12, -0x1

    int-to-float v2, v2

    iget v3, v0, Lru/stalker/anomaly/SquadHud;->gap:F

    mul-float/2addr v2, v3

    add-float v15, v1, v2

    const/high16 v1, 0x43960000    # 300.0f

    .line 501
    iget v2, v0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float/2addr v2, v1

    invoke-static {v15, v2}, Ljava/lang/Math;->max(FF)F

    move-result v4

    .line 502
    invoke-direct {v0}, Lru/stalker/anomaly/SquadHud;->hasMercs()Z

    move-result v1

    const/high16 v19, 0x40000000    # 2.0f

    if-eqz v1, :cond_e

    sub-float v2, v9, v4

    div-float v2, v2, v19

    iget v1, v0, Lru/stalker/anomaly/SquadHud;->headH:F

    add-float v3, v11, v1

    iget v1, v0, Lru/stalker/anomaly/SquadHud;->headGap:F

    add-float/2addr v3, v1

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lru/stalker/anomaly/SquadHud;->drawBar(Landroid/graphics/Canvas;FFFJ)V

    goto :goto_7

    .line 503
    :cond_e
    iget-object v1, v0, Lru/stalker/anomaly/SquadHud;->cmdRect:[Landroid/graphics/RectF;

    array-length v2, v1

    const/4 v3, 0x0

    :goto_6
    if-ge v3, v2, :cond_f

    aget-object v4, v1, v3

    invoke-virtual {v4}, Landroid/graphics/RectF;->setEmpty()V

    add-int/lit8 v3, v3, 0x1

    goto :goto_6

    :cond_f
    :goto_7
    sub-float v2, v9, v15

    div-float v9, v2, v19

    .line 504
    iget v1, v0, Lru/stalker/anomaly/SquadHud;->headH:F

    add-float v3, v11, v1

    iget v1, v0, Lru/stalker/anomaly/SquadHud;->headGap:F

    add-float/2addr v3, v1

    invoke-direct {v0}, Lru/stalker/anomaly/SquadHud;->barSpace()F

    move-result v1

    add-float v11, v3, v1

    .line 506
    iget-object v1, v0, Lru/stalker/anomaly/SquadHud;->mercs:Ljava/util/Map;

    invoke-interface {v1}, Ljava/util/Map;->values()Ljava/util/Collection;

    move-result-object v1

    invoke-interface {v1}, Ljava/util/Collection;->iterator()Ljava/util/Iterator;

    move-result-object v15

    const/16 v16, 0x0

    :goto_8
    invoke-interface {v15}, Ljava/util/Iterator;->hasNext()Z

    move-result v1

    if-eqz v1, :cond_10

    invoke-interface {v15}, Ljava/util/Iterator;->next()Ljava/lang/Object;

    move-result-object v1

    move-object v2, v1

    check-cast v2, Lru/stalker/anomaly/SquadHud$Merc;

    .line 507
    rem-int v1, v16, v12

    div-int v3, v16, v12

    int-to-float v1, v1

    .line 508
    iget v4, v0, Lru/stalker/anomaly/SquadHud;->cardW:F

    const/16 v19, 0x1

    iget v14, v0, Lru/stalker/anomaly/SquadHud;->gap:F

    add-float/2addr v4, v14

    mul-float/2addr v1, v4

    add-float/2addr v1, v9

    int-to-float v3, v3

    iget v4, v0, Lru/stalker/anomaly/SquadHud;->cardH:F

    add-float/2addr v4, v14

    mul-float/2addr v3, v4

    add-float v4, v11, v3

    move v3, v1

    move-object/from16 v1, p1

    invoke-direct/range {v0 .. v6}, Lru/stalker/anomaly/SquadHud;->drawCard(Landroid/graphics/Canvas;Lru/stalker/anomaly/SquadHud$Merc;FFJ)V

    add-int/lit8 v16, v16, 0x1

    goto :goto_8

    :cond_10
    const/16 v19, 0x1

    .line 512
    iget v1, v0, Lru/stalker/anomaly/SquadHud;->mode:I

    if-eq v1, v13, :cond_11

    iget-wide v1, v0, Lru/stalker/anomaly/SquadHud;->sentAt:J

    sub-long/2addr v5, v1

    cmp-long v1, v5, v17

    if-ltz v1, :cond_11

    iget v1, v0, Lru/stalker/anomaly/SquadHud;->pressCmd:I

    if-ltz v1, :cond_12

    :cond_11
    move/from16 v10, v19

    .line 514
    :cond_12
    iget-object v1, v0, Lru/stalker/anomaly/SquadHud;->h:Landroid/os/Handler;

    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->frame:Ljava/lang/Runnable;

    invoke-virtual {v1, v2}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    if-nez v10, :cond_14

    .line 515
    iget-boolean v1, v0, Lru/stalker/anomaly/SquadHud;->dragging:Z

    if-nez v1, :cond_14

    iget-boolean v1, v0, Lru/stalker/anomaly/SquadHud;->pressHead:Z

    if-eqz v1, :cond_13

    goto :goto_9

    .line 516
    :cond_13
    iput-wide v7, v0, Lru/stalker/anomaly/SquadHud;->lastFrame:J

    return-void

    .line 515
    :cond_14
    :goto_9
    iget-object v1, v0, Lru/stalker/anomaly/SquadHud;->h:Landroid/os/Handler;

    iget-object v2, v0, Lru/stalker/anomaly/SquadHud;->frame:Ljava/lang/Runnable;

    const-wide/16 v3, 0x21

    invoke-virtual {v1, v2, v3, v4}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method protected onLayout(ZIIII)V
    .locals 0

    .line 356
    invoke-super/range {p0 .. p5}, Landroid/view/View;->onLayout(ZIIII)V

    .line 357
    invoke-direct {p0}, Lru/stalker/anomaly/SquadHud;->place()V

    return-void
.end method

.method protected onMeasure(II)V
    .locals 4

    .line 342
    invoke-direct {p0}, Lru/stalker/anomaly/SquadHud;->fit()V

    .line 344
    iget-boolean p1, p0, Lru/stalker/anomaly/SquadHud;->collapsed:Z

    const/high16 p2, 0x40000000    # 2.0f

    if-nez p1, :cond_1

    iget-object p1, p0, Lru/stalker/anomaly/SquadHud;->mercs:Ljava/util/Map;

    invoke-interface {p1}, Ljava/util/Map;->isEmpty()Z

    move-result p1

    if-eqz p1, :cond_0

    goto :goto_0

    .line 348
    :cond_0
    invoke-direct {p0}, Lru/stalker/anomaly/SquadHud;->cols()I

    move-result p1

    invoke-direct {p0}, Lru/stalker/anomaly/SquadHud;->rows()I

    move-result v0

    int-to-float v1, p1

    .line 349
    iget v2, p0, Lru/stalker/anomaly/SquadHud;->cardW:F

    mul-float/2addr v1, v2

    add-int/lit8 p1, p1, -0x1

    int-to-float p1, p1

    iget v2, p0, Lru/stalker/anomaly/SquadHud;->gap:F

    mul-float/2addr p1, v2

    add-float/2addr v1, p1

    invoke-direct {p0}, Lru/stalker/anomaly/SquadHud;->headWidth()F

    move-result p1

    invoke-static {v1, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    const/high16 v1, 0x43960000    # 300.0f

    iget v2, p0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float/2addr v2, v1

    invoke-static {p1, v2}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iget v1, p0, Lru/stalker/anomaly/SquadHud;->pad:F

    mul-float/2addr v1, p2

    add-float/2addr p1, v1

    .line 350
    iget v1, p0, Lru/stalker/anomaly/SquadHud;->headH:F

    iget v2, p0, Lru/stalker/anomaly/SquadHud;->headGap:F

    add-float/2addr v1, v2

    invoke-direct {p0}, Lru/stalker/anomaly/SquadHud;->barSpace()F

    move-result v2

    add-float/2addr v1, v2

    int-to-float v2, v0

    iget v3, p0, Lru/stalker/anomaly/SquadHud;->cardH:F

    mul-float/2addr v2, v3

    add-float/2addr v1, v2

    add-int/lit8 v0, v0, -0x1

    int-to-float v0, v0

    iget v2, p0, Lru/stalker/anomaly/SquadHud;->gap:F

    mul-float/2addr v0, v2

    add-float/2addr v1, v0

    iget v0, p0, Lru/stalker/anomaly/SquadHud;->pad:F

    goto :goto_1

    .line 345
    :cond_1
    :goto_0
    invoke-direct {p0}, Lru/stalker/anomaly/SquadHud;->headWidth()F

    move-result p1

    iget v0, p0, Lru/stalker/anomaly/SquadHud;->pad:F

    mul-float v1, v0, p2

    add-float/2addr p1, v1

    .line 346
    iget v1, p0, Lru/stalker/anomaly/SquadHud;->headH:F

    :goto_1
    mul-float/2addr v0, p2

    add-float/2addr v1, v0

    .line 352
    invoke-static {p1}, Ljava/lang/Math;->round(F)I

    move-result p1

    invoke-static {v1}, Ljava/lang/Math;->round(F)I

    move-result p2

    invoke-virtual {p0, p1, p2}, Lru/stalker/anomaly/SquadHud;->setMeasuredDimension(II)V

    return-void
.end method

.method public onTouchEvent(Landroid/view/MotionEvent;)Z
    .locals 10

    .line 372
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getX()F

    move-result v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getY()F

    move-result v1

    .line 373
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v2

    const/4 v3, 0x0

    const/4 v4, 0x1

    if-eqz v2, :cond_f

    const/high16 v5, 0x41600000    # 14.0f

    const/4 v6, -0x1

    if-eq v2, v4, :cond_7

    const/4 v7, 0x2

    if-eq v2, v7, :cond_0

    const/4 v7, 0x3

    if-eq v2, v7, :cond_7

    return v3

    .line 401
    :cond_0
    iget-boolean v2, p0, Lru/stalker/anomaly/SquadHud;->pressChat:Z

    if-eqz v2, :cond_1

    return v4

    .line 402
    :cond_1
    iget v2, p0, Lru/stalker/anomaly/SquadHud;->pressCmd:I

    if-ltz v2, :cond_3

    .line 403
    iget-object p1, p0, Lru/stalker/anomaly/SquadHud;->cmdRect:[Landroid/graphics/RectF;

    aget-object p1, p1, v2

    .line 404
    new-instance v2, Landroid/graphics/RectF;

    iget v3, p1, Landroid/graphics/RectF;->left:F

    iget v5, p0, Lru/stalker/anomaly/SquadHud;->d:F

    const/high16 v7, 0x41200000    # 10.0f

    mul-float/2addr v5, v7

    sub-float/2addr v3, v5

    iget v5, p1, Landroid/graphics/RectF;->top:F

    iget v8, p0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float/2addr v8, v7

    sub-float/2addr v5, v8

    iget v8, p1, Landroid/graphics/RectF;->right:F

    iget v9, p0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float/2addr v9, v7

    add-float/2addr v8, v9

    iget p1, p1, Landroid/graphics/RectF;->bottom:F

    iget v9, p0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float/2addr v9, v7

    add-float/2addr p1, v9

    invoke-direct {v2, v3, v5, v8, p1}, Landroid/graphics/RectF;-><init>(FFFF)V

    invoke-virtual {v2, v0, v1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-nez p1, :cond_2

    .line 405
    iput v6, p0, Lru/stalker/anomaly/SquadHud;->pressCmd:I

    .line 406
    invoke-virtual {p0}, Lru/stalker/anomaly/SquadHud;->invalidate()V

    :cond_2
    return v4

    .line 410
    :cond_3
    iget-boolean v0, p0, Lru/stalker/anomaly/SquadHud;->pressHead:Z

    if-nez v0, :cond_4

    return v3

    .line 411
    :cond_4
    iget-boolean v0, p0, Lru/stalker/anomaly/SquadHud;->dragging:Z

    if-eqz v0, :cond_5

    .line 412
    invoke-virtual {p0}, Lru/stalker/anomaly/SquadHud;->getParent()Landroid/view/ViewParent;

    move-result-object v0

    check-cast v0, Landroid/view/View;

    if-eqz v0, :cond_6

    .line 413
    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v1

    if-lez v1, :cond_6

    .line 414
    iget v1, p0, Lru/stalker/anomaly/SquadHud;->startPX:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v2

    iget v3, p0, Lru/stalker/anomaly/SquadHud;->downX:F

    sub-float/2addr v2, v3

    invoke-virtual {v0}, Landroid/view/View;->getWidth()I

    move-result v3

    int-to-float v3, v3

    div-float/2addr v2, v3

    add-float/2addr v1, v2

    const/high16 v2, 0x3f800000    # 1.0f

    invoke-static {v2, v1}, Ljava/lang/Math;->min(FF)F

    move-result v1

    const/4 v2, 0x0

    invoke-static {v2, v1}, Ljava/lang/Math;->max(FF)F

    move-result v1

    iput v1, p0, Lru/stalker/anomaly/SquadHud;->posX:F

    .line 415
    iget v1, p0, Lru/stalker/anomaly/SquadHud;->startPY:F

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iget v3, p0, Lru/stalker/anomaly/SquadHud;->downY:F

    sub-float/2addr p1, v3

    invoke-virtual {v0}, Landroid/view/View;->getHeight()I

    move-result v0

    int-to-float v0, v0

    div-float/2addr p1, v0

    add-float/2addr v1, p1

    const p1, 0x3f59999a    # 0.85f

    invoke-static {p1, v1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    invoke-static {v2, p1}, Ljava/lang/Math;->max(FF)F

    move-result p1

    iput p1, p0, Lru/stalker/anomaly/SquadHud;->posY:F

    .line 416
    invoke-direct {p0}, Lru/stalker/anomaly/SquadHud;->place()V

    goto :goto_0

    .line 418
    :cond_5
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iget v1, p0, Lru/stalker/anomaly/SquadHud;->downX:F

    sub-float/2addr v0, v1

    float-to-double v0, v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iget v2, p0, Lru/stalker/anomaly/SquadHud;->downY:F

    sub-float/2addr p1, v2

    float-to-double v2, p1

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v0

    iget p1, p0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float/2addr p1, v5

    float-to-double v2, p1

    cmpl-double p1, v0, v2

    if-lez p1, :cond_6

    .line 419
    iget-object p1, p0, Lru/stalker/anomaly/SquadHud;->h:Landroid/os/Handler;

    iget-object v0, p0, Lru/stalker/anomaly/SquadHud;->longPress:Ljava/lang/Runnable;

    invoke-virtual {p1, v0}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    :cond_6
    :goto_0
    return v4

    .line 424
    :cond_7
    iget-boolean v2, p0, Lru/stalker/anomaly/SquadHud;->pressChat:Z

    if-eqz v2, :cond_9

    .line 425
    iput-boolean v3, p0, Lru/stalker/anomaly/SquadHud;->pressChat:Z

    .line 426
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    if-ne p1, v4, :cond_8

    iget-object p1, p0, Lru/stalker/anomaly/SquadHud;->onChat:Ljava/lang/Runnable;

    if-eqz p1, :cond_8

    iget-object p1, p0, Lru/stalker/anomaly/SquadHud;->chatRect:Landroid/graphics/RectF;

    invoke-virtual {p1, v0, v1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result p1

    if-eqz p1, :cond_8

    iget-object p1, p0, Lru/stalker/anomaly/SquadHud;->onChat:Ljava/lang/Runnable;

    invoke-interface {p1}, Ljava/lang/Runnable;->run()V

    .line 427
    :cond_8
    invoke-virtual {p0}, Lru/stalker/anomaly/SquadHud;->invalidate()V

    return v4

    .line 430
    :cond_9
    iget v0, p0, Lru/stalker/anomaly/SquadHud;->pressCmd:I

    if-ltz v0, :cond_b

    .line 432
    iput v6, p0, Lru/stalker/anomaly/SquadHud;->pressCmd:I

    .line 433
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result p1

    if-ne p1, v4, :cond_a

    invoke-direct {p0, v0}, Lru/stalker/anomaly/SquadHud;->command(I)V

    .line 434
    :cond_a
    invoke-virtual {p0}, Lru/stalker/anomaly/SquadHud;->invalidate()V

    return v4

    .line 437
    :cond_b
    iget-boolean v0, p0, Lru/stalker/anomaly/SquadHud;->pressHead:Z

    if-nez v0, :cond_c

    return v3

    .line 438
    :cond_c
    iget-object v0, p0, Lru/stalker/anomaly/SquadHud;->h:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/anomaly/SquadHud;->longPress:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 439
    iput-boolean v3, p0, Lru/stalker/anomaly/SquadHud;->pressHead:Z

    .line 440
    iget-boolean v0, p0, Lru/stalker/anomaly/SquadHud;->dragging:Z

    if-eqz v0, :cond_d

    .line 441
    iput-boolean v3, p0, Lru/stalker/anomaly/SquadHud;->dragging:Z

    .line 442
    iget-object p1, p0, Lru/stalker/anomaly/SquadHud;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "squad_hud_x"

    iget v1, p0, Lru/stalker/anomaly/SquadHud;->posX:F

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "squad_hud_y"

    iget v1, p0, Lru/stalker/anomaly/SquadHud;->posY:F

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putFloat(Ljava/lang/String;F)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    goto :goto_1

    .line 443
    :cond_d
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getActionMasked()I

    move-result v0

    if-ne v0, v4, :cond_e

    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iget-wide v2, p0, Lru/stalker/anomaly/SquadHud;->downAt:J

    sub-long/2addr v0, v2

    const-wide/16 v2, 0x190

    cmp-long v0, v0, v2

    if-gez v0, :cond_e

    .line 444
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iget v1, p0, Lru/stalker/anomaly/SquadHud;->downX:F

    sub-float/2addr v0, v1

    float-to-double v0, v0

    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iget v2, p0, Lru/stalker/anomaly/SquadHud;->downY:F

    sub-float/2addr p1, v2

    float-to-double v2, p1

    invoke-static {v0, v1, v2, v3}, Ljava/lang/Math;->hypot(DD)D

    move-result-wide v0

    iget p1, p0, Lru/stalker/anomaly/SquadHud;->d:F

    mul-float/2addr p1, v5

    float-to-double v2, p1

    cmpg-double p1, v0, v2

    if-gez p1, :cond_e

    .line 445
    iget-boolean p1, p0, Lru/stalker/anomaly/SquadHud;->collapsed:Z

    xor-int/2addr p1, v4

    iput-boolean p1, p0, Lru/stalker/anomaly/SquadHud;->collapsed:Z

    .line 446
    iget-object p1, p0, Lru/stalker/anomaly/SquadHud;->prefs:Landroid/content/SharedPreferences;

    invoke-interface {p1}, Landroid/content/SharedPreferences;->edit()Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    const-string v0, "squad_hud_min"

    iget-boolean v1, p0, Lru/stalker/anomaly/SquadHud;->collapsed:Z

    invoke-interface {p1, v0, v1}, Landroid/content/SharedPreferences$Editor;->putBoolean(Ljava/lang/String;Z)Landroid/content/SharedPreferences$Editor;

    move-result-object p1

    invoke-interface {p1}, Landroid/content/SharedPreferences$Editor;->apply()V

    .line 447
    iget-boolean p1, p0, Lru/stalker/anomaly/SquadHud;->collapsed:Z

    iput-boolean p1, p0, Lru/stalker/anomaly/SquadHud;->lastCollapsed:Z

    .line 448
    invoke-virtual {p0}, Lru/stalker/anomaly/SquadHud;->requestLayout()V

    .line 450
    :cond_e
    :goto_1
    invoke-virtual {p0}, Lru/stalker/anomaly/SquadHud;->invalidate()V

    return v4

    .line 375
    :cond_f
    iget-object v2, p0, Lru/stalker/anomaly/SquadHud;->chatRect:Landroid/graphics/RectF;

    invoke-virtual {v2}, Landroid/graphics/RectF;->isEmpty()Z

    move-result v2

    if-nez v2, :cond_10

    iget-object v2, p0, Lru/stalker/anomaly/SquadHud;->chatRect:Landroid/graphics/RectF;

    invoke-virtual {v2, v0, v1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v2

    if-eqz v2, :cond_10

    .line 376
    iput-boolean v4, p0, Lru/stalker/anomaly/SquadHud;->pressChat:Z

    .line 377
    invoke-virtual {p0}, Lru/stalker/anomaly/SquadHud;->invalidate()V

    return v4

    .line 380
    :cond_10
    iget-boolean v2, p0, Lru/stalker/anomaly/SquadHud;->collapsed:Z

    if-nez v2, :cond_12

    move v2, v3

    .line 381
    :goto_2
    iget-object v5, p0, Lru/stalker/anomaly/SquadHud;->cmdRect:[Landroid/graphics/RectF;

    array-length v6, v5

    if-ge v2, v6, :cond_12

    .line 382
    aget-object v5, v5, v2

    invoke-virtual {v5, v0, v1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v5

    if-nez v5, :cond_11

    add-int/lit8 v2, v2, 0x1

    goto :goto_2

    .line 383
    :cond_11
    iput v2, p0, Lru/stalker/anomaly/SquadHud;->pressCmd:I

    .line 384
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lru/stalker/anomaly/SquadHud;->pressAt:J

    .line 385
    invoke-virtual {p0}, Lru/stalker/anomaly/SquadHud;->invalidate()V

    return v4

    .line 389
    :cond_12
    iget-object v2, p0, Lru/stalker/anomaly/SquadHud;->headRect:Landroid/graphics/RectF;

    invoke-virtual {v2, v0, v1}, Landroid/graphics/RectF;->contains(FF)Z

    move-result v0

    if-nez v0, :cond_13

    return v3

    .line 390
    :cond_13
    iput-boolean v4, p0, Lru/stalker/anomaly/SquadHud;->pressHead:Z

    .line 391
    iput-boolean v3, p0, Lru/stalker/anomaly/SquadHud;->dragging:Z

    .line 392
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawX()F

    move-result v0

    iput v0, p0, Lru/stalker/anomaly/SquadHud;->downX:F

    .line 393
    invoke-virtual {p1}, Landroid/view/MotionEvent;->getRawY()F

    move-result p1

    iput p1, p0, Lru/stalker/anomaly/SquadHud;->downY:F

    .line 394
    iget p1, p0, Lru/stalker/anomaly/SquadHud;->posX:F

    iput p1, p0, Lru/stalker/anomaly/SquadHud;->startPX:F

    .line 395
    iget p1, p0, Lru/stalker/anomaly/SquadHud;->posY:F

    iput p1, p0, Lru/stalker/anomaly/SquadHud;->startPY:F

    .line 396
    invoke-static {}, Landroid/os/SystemClock;->uptimeMillis()J

    move-result-wide v0

    iput-wide v0, p0, Lru/stalker/anomaly/SquadHud;->downAt:J

    .line 397
    iget-object p1, p0, Lru/stalker/anomaly/SquadHud;->h:Landroid/os/Handler;

    iget-object v0, p0, Lru/stalker/anomaly/SquadHud;->longPress:Ljava/lang/Runnable;

    const-wide/16 v1, 0x1a4

    invoke-virtual {p1, v0, v1, v2}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    .line 398
    invoke-virtual {p0}, Lru/stalker/anomaly/SquadHud;->invalidate()V

    return v4
.end method

.method setChatUnread(I)V
    .locals 1

    .line 321
    iget v0, p0, Lru/stalker/anomaly/SquadHud;->chatUnread:I

    if-ne p1, v0, :cond_0

    return-void

    .line 322
    :cond_0
    iput p1, p0, Lru/stalker/anomaly/SquadHud;->chatUnread:I

    .line 323
    invoke-virtual {p0}, Lru/stalker/anomaly/SquadHud;->requestLayout()V

    .line 324
    invoke-virtual {p0}, Lru/stalker/anomaly/SquadHud;->invalidate()V

    return-void
.end method

.method setOnChat(Ljava/lang/Runnable;)V
    .locals 0

    .line 318
    iput-object p1, p0, Lru/stalker/anomaly/SquadHud;->onChat:Ljava/lang/Runnable;

    return-void
.end method

.method start()V
    .locals 4

    .line 159
    iget-object v0, p0, Lru/stalker/anomaly/SquadHud;->h:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/anomaly/SquadHud;->poll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 160
    iget-object v0, p0, Lru/stalker/anomaly/SquadHud;->h:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/anomaly/SquadHud;->poll:Ljava/lang/Runnable;

    const-wide/16 v2, 0x3e8

    invoke-virtual {v0, v1, v2, v3}, Landroid/os/Handler;->postDelayed(Ljava/lang/Runnable;J)Z

    return-void
.end method

.method stop()V
    .locals 2

    .line 164
    iget-object v0, p0, Lru/stalker/anomaly/SquadHud;->h:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/anomaly/SquadHud;->poll:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 165
    iget-object v0, p0, Lru/stalker/anomaly/SquadHud;->h:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/anomaly/SquadHud;->frame:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 167
    iget-object v0, p0, Lru/stalker/anomaly/SquadHud;->h:Landroid/os/Handler;

    iget-object v1, p0, Lru/stalker/anomaly/SquadHud;->longPress:Ljava/lang/Runnable;

    invoke-virtual {v0, v1}, Landroid/os/Handler;->removeCallbacks(Ljava/lang/Runnable;)V

    .line 168
    invoke-virtual {p0}, Lru/stalker/anomaly/SquadHud;->animate()Landroid/view/ViewPropertyAnimator;

    move-result-object v0

    invoke-virtual {v0}, Landroid/view/ViewPropertyAnimator;->cancel()V

    return-void
.end method
