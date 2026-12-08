.class final Lru/stalker/anomaly/SkinViewNative;
.super Ljava/lang/Object;
.source "SkinViewNative.java"


# static fields
.field static final OK:Z


# direct methods
.method static constructor <clinit>()V
    .locals 1

    .line 13
    :try_start_0
    const-string v0, "skinview"

    invoke-static {v0}, Ljava/lang/System;->loadLibrary(Ljava/lang/String;)V
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    const/4 v0, 0x1

    goto :goto_0

    :catchall_0
    const/4 v0, 0x0

    .line 18
    :goto_0
    sput-boolean v0, Lru/stalker/anomaly/SkinViewNative;->OK:Z

    return-void
.end method

.method private constructor <init>()V
    .locals 0

    .line 21
    invoke-direct {p0}, Ljava/lang/Object;-><init>()V

    return-void
.end method

.method static native accent(JFFF)V
.end method

.method static native create()J
.end method

.method static native destroy(J)V
.end method

.method static native draw(JIIF)Z
.end method

.method static native glInit(J)V
.end method

.method static native glRelease(J)V
.end method

.method static native item(JZ)V
.end method

.method static native mount(Ljava/lang/String;)Z
.end method

.method static native prepare(JLjava/lang/String;)Ljava/lang/String;
.end method

.method static native transparent(JZ)V
.end method

.method static native view(JFFFF)V
.end method

.method static native weapon(JI)V
.end method
