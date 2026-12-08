.class final Lru/stalker/soc/ModelView$Render;
.super Ljava/lang/Thread;
.source "ModelView.java"


# annotations
.annotation system Ldalvik/annotation/EnclosingClass;
    value = Lru/stalker/soc/ModelView;
.end annotation

.annotation system Ldalvik/annotation/InnerClass;
    accessFlags = 0x12
    name = "Render"
.end annotation


# instance fields
.field private final lock:Ljava/lang/Object;

.field volatile quit:Z

.field volatile ready:Z

.field private final st:Landroid/graphics/SurfaceTexture;

.field final synthetic this$0:Lru/stalker/soc/ModelView;


# direct methods
.method constructor <init>(Lru/stalker/soc/ModelView;Landroid/graphics/SurfaceTexture;)V
    .locals 0

    .line 244
    iput-object p1, p0, Lru/stalker/soc/ModelView$Render;->this$0:Lru/stalker/soc/ModelView;

    .line 245
    const-string p1, "skinview"

    invoke-direct {p0, p1}, Ljava/lang/Thread;-><init>(Ljava/lang/String;)V

    .line 242
    new-instance p1, Ljava/lang/Object;

    invoke-direct {p1}, Ljava/lang/Object;-><init>()V

    iput-object p1, p0, Lru/stalker/soc/ModelView$Render;->lock:Ljava/lang/Object;

    .line 246
    iput-object p2, p0, Lru/stalker/soc/ModelView$Render;->st:Landroid/graphics/SurfaceTexture;

    return-void
.end method

.method private choose(Landroid/opengl/EGLDisplay;)Landroid/opengl/EGLConfig;
    .locals 12

    const/16 v0, 0x11

    .line 332
    new-array v0, v0, [I

    fill-array-data v0, :array_0

    const/16 v1, 0xd

    new-array v2, v1, [I

    fill-array-data v2, :array_1

    new-array v1, v1, [I

    fill-array-data v1, :array_2

    filled-new-array {v0, v2, v1}, [[I

    move-result-object v0

    const/4 v1, 0x0

    move v2, v1

    :goto_0
    const/4 v3, 0x3

    if-ge v2, v3, :cond_1

    .line 340
    aget-object v5, v0, v2

    const/4 v3, 0x1

    .line 341
    new-array v7, v3, [Landroid/opengl/EGLConfig;

    .line 342
    new-array v10, v3, [I

    const/4 v9, 0x1

    const/4 v11, 0x0

    const/4 v6, 0x0

    const/4 v8, 0x0

    move-object v4, p1

    .line 343
    invoke-static/range {v4 .. v11}, Landroid/opengl/EGL14;->eglChooseConfig(Landroid/opengl/EGLDisplay;[II[Landroid/opengl/EGLConfig;II[II)Z

    move-result p1

    if-eqz p1, :cond_0

    aget p1, v10, v1

    if-lez p1, :cond_0

    aget-object p1, v7, v1

    return-object p1

    :cond_0
    add-int/lit8 v2, v2, 0x1

    move-object p1, v4

    goto :goto_0

    :cond_1
    const/4 p1, 0x0

    return-object p1

    nop

    :array_0
    .array-data 4
        0x3024
        0x8
        0x3023
        0x8
        0x3022
        0x8
        0x3021
        0x8
        0x3025
        0x18
        0x3040
        0x40
        0x3032
        0x1
        0x3031
        0x4
        0x3038
    .end array-data

    :array_1
    .array-data 4
        0x3024
        0x8
        0x3023
        0x8
        0x3022
        0x8
        0x3021
        0x8
        0x3025
        0x18
        0x3040
        0x40
        0x3038
    .end array-data

    :array_2
    .array-data 4
        0x3024
        0x8
        0x3023
        0x8
        0x3022
        0x8
        0x3021
        0x8
        0x3025
        0x10
        0x3040
        0x40
        0x3038
    .end array-data
.end method

.method static synthetic lambda$run$3(Lru/stalker/soc/ModelView;)V
    .locals 0

    .line 271
    invoke-static {p0}, Lru/stalker/soc/ModelView;->-$$Nest$mrequest(Lru/stalker/soc/ModelView;)V

    return-void
.end method

.method private step(F)V
    .locals 7

    .line 318
    iget-object v0, p0, Lru/stalker/soc/ModelView$Render;->this$0:Lru/stalker/soc/ModelView;

    invoke-static {v0}, Lru/stalker/soc/ModelView;->-$$Nest$fgetintro(Lru/stalker/soc/ModelView;)F

    move-result v0

    const/high16 v1, 0x3f800000    # 1.0f

    cmpg-float v0, v0, v1

    if-gez v0, :cond_0

    iget-object v0, p0, Lru/stalker/soc/ModelView$Render;->this$0:Lru/stalker/soc/ModelView;

    invoke-static {v0}, Lru/stalker/soc/ModelView;->-$$Nest$fgetintro(Lru/stalker/soc/ModelView;)F

    move-result v2

    const v3, 0x3f666666    # 0.9f

    div-float v3, p1, v3

    add-float/2addr v2, v3

    invoke-static {v1, v2}, Ljava/lang/Math;->min(FF)F

    move-result v2

    invoke-static {v0, v2}, Lru/stalker/soc/ModelView;->-$$Nest$fputintro(Lru/stalker/soc/ModelView;F)V

    .line 319
    :cond_0
    iget-object v0, p0, Lru/stalker/soc/ModelView$Render;->this$0:Lru/stalker/soc/ModelView;

    invoke-static {v0}, Lru/stalker/soc/ModelView;->-$$Nest$fgetdragging(Lru/stalker/soc/ModelView;)Z

    move-result v0

    if-nez v0, :cond_2

    .line 320
    iget-object v0, p0, Lru/stalker/soc/ModelView$Render;->this$0:Lru/stalker/soc/ModelView;

    invoke-static {v0}, Lru/stalker/soc/ModelView;->-$$Nest$fgetspin(Lru/stalker/soc/ModelView;)F

    move-result v0

    invoke-static {v0}, Ljava/lang/Math;->abs(F)F

    move-result v0

    cmpl-float v0, v0, v1

    if-lez v0, :cond_1

    .line 321
    iget-object v0, p0, Lru/stalker/soc/ModelView$Render;->this$0:Lru/stalker/soc/ModelView;

    iget v2, v0, Lru/stalker/soc/ModelView;->yaw:F

    iget-object v3, p0, Lru/stalker/soc/ModelView$Render;->this$0:Lru/stalker/soc/ModelView;

    invoke-static {v3}, Lru/stalker/soc/ModelView;->-$$Nest$fgetspin(Lru/stalker/soc/ModelView;)F

    move-result v3

    mul-float/2addr v3, p1

    add-float/2addr v2, v3

    iput v2, v0, Lru/stalker/soc/ModelView;->yaw:F

    .line 322
    iget-object v0, p0, Lru/stalker/soc/ModelView$Render;->this$0:Lru/stalker/soc/ModelView;

    invoke-static {v0}, Lru/stalker/soc/ModelView;->-$$Nest$fgetspin(Lru/stalker/soc/ModelView;)F

    move-result v2

    const-wide v3, 0x3fcc28f5c28f5c29L    # 0.22

    float-to-double v5, p1

    invoke-static {v3, v4, v5, v6}, Ljava/lang/Math;->pow(DD)D

    move-result-wide v3

    double-to-float v3, v3

    mul-float/2addr v2, v3

    invoke-static {v0, v2}, Lru/stalker/soc/ModelView;->-$$Nest$fputspin(Lru/stalker/soc/ModelView;F)V

    goto :goto_0

    .line 323
    :cond_1
    iget-object v0, p0, Lru/stalker/soc/ModelView$Render;->this$0:Lru/stalker/soc/ModelView;

    iget-boolean v0, v0, Lru/stalker/soc/ModelView;->autoSpin:Z

    if-eqz v0, :cond_2

    invoke-static {}, Ljava/lang/System;->currentTimeMillis()J

    move-result-wide v2

    iget-object v0, p0, Lru/stalker/soc/ModelView$Render;->this$0:Lru/stalker/soc/ModelView;

    invoke-static {v0}, Lru/stalker/soc/ModelView;->-$$Nest$fgettouchAt(Lru/stalker/soc/ModelView;)J

    move-result-wide v4

    sub-long/2addr v2, v4

    const-wide/16 v4, 0xfa0

    cmp-long v0, v2, v4

    if-lez v0, :cond_2

    .line 324
    iget-object v0, p0, Lru/stalker/soc/ModelView$Render;->this$0:Lru/stalker/soc/ModelView;

    iget v2, v0, Lru/stalker/soc/ModelView;->yaw:F

    const/high16 v3, 0x41300000    # 11.0f

    mul-float/2addr v3, p1

    add-float/2addr v2, v3

    iput v2, v0, Lru/stalker/soc/ModelView;->yaw:F

    .line 327
    :cond_2
    :goto_0
    iget-object v0, p0, Lru/stalker/soc/ModelView$Render;->this$0:Lru/stalker/soc/ModelView;

    iget v2, v0, Lru/stalker/soc/ModelView;->zoom:F

    iget-object v3, p0, Lru/stalker/soc/ModelView$Render;->this$0:Lru/stalker/soc/ModelView;

    iget v3, v3, Lru/stalker/soc/ModelView;->zoomTarget:F

    iget-object v4, p0, Lru/stalker/soc/ModelView$Render;->this$0:Lru/stalker/soc/ModelView;

    iget v4, v4, Lru/stalker/soc/ModelView;->zoom:F

    sub-float/2addr v3, v4

    const/high16 v4, 0x41000000    # 8.0f

    mul-float/2addr p1, v4

    invoke-static {v1, p1}, Ljava/lang/Math;->min(FF)F

    move-result p1

    mul-float/2addr v3, p1

    add-float/2addr v2, v3

    iput v2, v0, Lru/stalker/soc/ModelView;->zoom:F

    return-void
.end method


# virtual methods
.method synthetic lambda$run$0$ru-stalker-soc-ModelView$Render()V
    .locals 2

    .line 256
    iget-object v0, p0, Lru/stalker/soc/ModelView$Render;->this$0:Lru/stalker/soc/ModelView;

    invoke-static {v0}, Lru/stalker/soc/ModelView;->-$$Nest$fgetlistener(Lru/stalker/soc/ModelView;)Lru/stalker/soc/ModelView$Listener;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/soc/ModelView$Render;->this$0:Lru/stalker/soc/ModelView;

    invoke-static {v0}, Lru/stalker/soc/ModelView;->-$$Nest$fgetlistener(Lru/stalker/soc/ModelView;)Lru/stalker/soc/ModelView$Listener;

    move-result-object v0

    const-string v1, "3D-\u041f\u0420\u041e\u0421\u041c\u041e\u0422\u0420 \u041d\u0415\u0414\u041e\u0421\u0422\u0423\u041f\u0415\u041d \u041d\u0410 \u042d\u0422\u041e\u041c \u0422\u0415\u041b\u0415\u0424\u041e\u041d\u0415"

    invoke-interface {v0, v1}, Lru/stalker/soc/ModelView$Listener;->shown(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$run$1$ru-stalker-soc-ModelView$Render()V
    .locals 2

    .line 258
    iget-object v0, p0, Lru/stalker/soc/ModelView$Render;->this$0:Lru/stalker/soc/ModelView;

    invoke-static {v0}, Lru/stalker/soc/ModelView;->-$$Nest$fgetlistener(Lru/stalker/soc/ModelView;)Lru/stalker/soc/ModelView$Listener;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/soc/ModelView$Render;->this$0:Lru/stalker/soc/ModelView;

    invoke-static {v0}, Lru/stalker/soc/ModelView;->-$$Nest$fgetlistener(Lru/stalker/soc/ModelView;)Lru/stalker/soc/ModelView$Listener;

    move-result-object v0

    const-string v1, "3D-\u041f\u0420\u041e\u0421\u041c\u041e\u0422\u0420 \u041d\u0415\u0414\u041e\u0421\u0422\u0423\u041f\u0415\u041d \u041d\u0410 \u042d\u0422\u041e\u041c \u0422\u0415\u041b\u0415\u0424\u041e\u041d\u0415"

    invoke-interface {v0, v1}, Lru/stalker/soc/ModelView$Listener;->shown(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$run$2$ru-stalker-soc-ModelView$Render()V
    .locals 2

    .line 265
    iget-object v0, p0, Lru/stalker/soc/ModelView$Render;->this$0:Lru/stalker/soc/ModelView;

    invoke-static {v0}, Lru/stalker/soc/ModelView;->-$$Nest$fgetlistener(Lru/stalker/soc/ModelView;)Lru/stalker/soc/ModelView$Listener;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/soc/ModelView$Render;->this$0:Lru/stalker/soc/ModelView;

    invoke-static {v0}, Lru/stalker/soc/ModelView;->-$$Nest$fgetlistener(Lru/stalker/soc/ModelView;)Lru/stalker/soc/ModelView$Listener;

    move-result-object v0

    const-string v1, "3D-\u041f\u0420\u041e\u0421\u041c\u041e\u0422\u0420 \u041d\u0415\u0414\u041e\u0421\u0422\u0423\u041f\u0415\u041d \u041d\u0410 \u042d\u0422\u041e\u041c \u0422\u0415\u041b\u0415\u0424\u041e\u041d\u0415"

    invoke-interface {v0, v1}, Lru/stalker/soc/ModelView$Listener;->shown(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method synthetic lambda$run$4$ru-stalker-soc-ModelView$Render()V
    .locals 2

    .line 302
    iget-object v0, p0, Lru/stalker/soc/ModelView$Render;->this$0:Lru/stalker/soc/ModelView;

    invoke-static {v0}, Lru/stalker/soc/ModelView;->-$$Nest$fgetlistener(Lru/stalker/soc/ModelView;)Lru/stalker/soc/ModelView$Listener;

    move-result-object v0

    if-eqz v0, :cond_0

    iget-object v0, p0, Lru/stalker/soc/ModelView$Render;->this$0:Lru/stalker/soc/ModelView;

    invoke-static {v0}, Lru/stalker/soc/ModelView;->-$$Nest$fgetlistener(Lru/stalker/soc/ModelView;)Lru/stalker/soc/ModelView$Listener;

    move-result-object v0

    const/4 v1, 0x0

    invoke-interface {v0, v1}, Lru/stalker/soc/ModelView$Listener;->shown(Ljava/lang/String;)V

    :cond_0
    return-void
.end method

.method public run()V
    .locals 19

    move-object/from16 v1, p0

    const/4 v0, 0x0

    .line 254
    invoke-static {v0}, Landroid/opengl/EGL14;->eglGetDisplay(I)Landroid/opengl/EGLDisplay;

    move-result-object v2

    const/4 v3, 0x2

    .line 255
    new-array v3, v3, [I

    const/4 v4, 0x1

    .line 256
    invoke-static {v2, v3, v0, v3, v4}, Landroid/opengl/EGL14;->eglInitialize(Landroid/opengl/EGLDisplay;[II[II)Z

    move-result v3

    if-nez v3, :cond_0

    iget-object v0, v1, Lru/stalker/soc/ModelView$Render;->this$0:Lru/stalker/soc/ModelView;

    invoke-static {v0}, Lru/stalker/soc/ModelView;->-$$Nest$fgetui(Lru/stalker/soc/ModelView;)Landroid/os/Handler;

    move-result-object v0

    new-instance v2, Lru/stalker/soc/ModelView$Render$$ExternalSyntheticLambda0;

    invoke-direct {v2, v1}, Lru/stalker/soc/ModelView$Render$$ExternalSyntheticLambda0;-><init>(Lru/stalker/soc/ModelView$Render;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 257
    :cond_0
    invoke-direct {v1, v2}, Lru/stalker/soc/ModelView$Render;->choose(Landroid/opengl/EGLDisplay;)Landroid/opengl/EGLConfig;

    move-result-object v3

    if-nez v3, :cond_1

    .line 258
    iget-object v0, v1, Lru/stalker/soc/ModelView$Render;->this$0:Lru/stalker/soc/ModelView;

    invoke-static {v0}, Lru/stalker/soc/ModelView;->-$$Nest$fgetui(Lru/stalker/soc/ModelView;)Landroid/os/Handler;

    move-result-object v0

    new-instance v2, Lru/stalker/soc/ModelView$Render$$ExternalSyntheticLambda1;

    invoke-direct {v2, v1}, Lru/stalker/soc/ModelView$Render$$ExternalSyntheticLambda1;-><init>(Lru/stalker/soc/ModelView$Render;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void

    .line 259
    :cond_1
    sget-object v5, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    const/16 v6, 0x3098

    const/4 v7, 0x3

    const/16 v8, 0x3038

    filled-new-array {v6, v7, v8}, [I

    move-result-object v6

    invoke-static {v2, v3, v5, v6, v0}, Landroid/opengl/EGL14;->eglCreateContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;Landroid/opengl/EGLContext;[II)Landroid/opengl/EGLContext;

    move-result-object v5

    .line 261
    iget-object v6, v1, Lru/stalker/soc/ModelView$Render;->st:Landroid/graphics/SurfaceTexture;

    filled-new-array {v8}, [I

    move-result-object v7

    invoke-static {v2, v3, v6, v7, v0}, Landroid/opengl/EGL14;->eglCreateWindowSurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLConfig;Ljava/lang/Object;[II)Landroid/opengl/EGLSurface;

    move-result-object v3

    .line 262
    sget-object v6, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    if-eq v5, v6, :cond_b

    sget-object v6, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    if-eq v3, v6, :cond_b

    invoke-static {v2, v3, v3, v5}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    move-result v6

    if-nez v6, :cond_2

    goto/16 :goto_7

    .line 268
    :cond_2
    iget-object v6, v1, Lru/stalker/soc/ModelView$Render;->this$0:Lru/stalker/soc/ModelView;

    invoke-static {v6}, Lru/stalker/soc/ModelView;->-$$Nest$fgeth(Lru/stalker/soc/ModelView;)J

    move-result-wide v6

    invoke-static {v6, v7}, Lru/stalker/soc/SkinViewNative;->glInit(J)V

    .line 269
    iput-boolean v4, v1, Lru/stalker/soc/ModelView$Render;->ready:Z

    .line 271
    iget-object v6, v1, Lru/stalker/soc/ModelView$Render;->this$0:Lru/stalker/soc/ModelView;

    invoke-static {v6}, Lru/stalker/soc/ModelView;->-$$Nest$fgetui(Lru/stalker/soc/ModelView;)Landroid/os/Handler;

    move-result-object v6

    iget-object v7, v1, Lru/stalker/soc/ModelView$Render;->this$0:Lru/stalker/soc/ModelView;

    new-instance v8, Lru/stalker/soc/ModelView$Render$$ExternalSyntheticLambda3;

    invoke-direct {v8, v7}, Lru/stalker/soc/ModelView$Render$$ExternalSyntheticLambda3;-><init>(Lru/stalker/soc/ModelView;)V

    invoke-virtual {v6, v8}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 272
    new-array v6, v4, [I

    new-array v4, v4, [I

    const-wide/16 v7, 0x0

    move-wide v9, v7

    .line 274
    :goto_0
    iget-boolean v11, v1, Lru/stalker/soc/ModelView$Render;->quit:Z

    if-nez v11, :cond_a

    .line 275
    iget-object v11, v1, Lru/stalker/soc/ModelView$Render;->this$0:Lru/stalker/soc/ModelView;

    invoke-static {v11}, Lru/stalker/soc/ModelView;->-$$Nest$fgetpaused(Lru/stalker/soc/ModelView;)Z

    move-result v11

    if-nez v11, :cond_9

    iget-object v11, v1, Lru/stalker/soc/ModelView$Render;->this$0:Lru/stalker/soc/ModelView;

    invoke-static {v11}, Lru/stalker/soc/ModelView;->-$$Nest$fgetvisible(Lru/stalker/soc/ModelView;)Z

    move-result v11

    if-nez v11, :cond_3

    goto/16 :goto_3

    .line 282
    :cond_3
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v11

    cmp-long v13, v9, v7

    if-nez v13, :cond_4

    const/4 v9, 0x0

    goto :goto_1

    :cond_4
    sub-long v9, v11, v9

    long-to-float v9, v9

    const v10, 0x4e6e6b28    # 1.0E9f

    div-float/2addr v9, v10

    const v10, 0x3dcccccd    # 0.1f

    .line 283
    invoke-static {v10, v9}, Ljava/lang/Math;->min(FF)F

    move-result v9

    .line 285
    :goto_1
    invoke-direct {v1, v9}, Lru/stalker/soc/ModelView$Render;->step(F)V

    .line 286
    iget-object v10, v1, Lru/stalker/soc/ModelView$Render;->this$0:Lru/stalker/soc/ModelView;

    invoke-static {v10}, Lru/stalker/soc/ModelView;->-$$Nest$fgeth(Lru/stalker/soc/ModelView;)J

    move-result-wide v13

    cmp-long v10, v13, v7

    if-nez v10, :cond_5

    goto/16 :goto_6

    :cond_5
    const/16 v10, 0x3057

    .line 288
    invoke-static {v2, v3, v10, v6, v0}, Landroid/opengl/EGL14;->eglQuerySurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;I[II)Z

    const/16 v10, 0x3056

    .line 289
    invoke-static {v2, v3, v10, v4, v0}, Landroid/opengl/EGL14;->eglQuerySurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;I[II)Z

    .line 290
    iget-object v10, v1, Lru/stalker/soc/ModelView$Render;->this$0:Lru/stalker/soc/ModelView;

    iget-boolean v10, v10, Lru/stalker/soc/ModelView;->transparent:Z

    invoke-static {v13, v14, v10}, Lru/stalker/soc/SkinViewNative;->transparent(JZ)V

    .line 291
    invoke-static {}, Lru/stalker/soc/ModelView;->-$$Nest$sfgetitemOk()Z

    move-result v10

    if-eqz v10, :cond_6

    .line 292
    :try_start_0
    iget-object v10, v1, Lru/stalker/soc/ModelView$Render;->this$0:Lru/stalker/soc/ModelView;

    iget-boolean v10, v10, Lru/stalker/soc/ModelView;->item:Z

    invoke-static {v13, v14, v10}, Lru/stalker/soc/SkinViewNative;->item(JZ)V
    :try_end_0
    .catch Ljava/lang/UnsatisfiedLinkError; {:try_start_0 .. :try_end_0} :catch_0

    goto :goto_2

    :catch_0
    invoke-static {v0}, Lru/stalker/soc/ModelView;->-$$Nest$sfputitemOk(Z)V

    .line 294
    :cond_6
    :goto_2
    iget-object v10, v1, Lru/stalker/soc/ModelView$Render;->this$0:Lru/stalker/soc/ModelView;

    invoke-static {v10}, Lru/stalker/soc/ModelView;->-$$Nest$fgetintro(Lru/stalker/soc/ModelView;)F

    move-result v10

    const/high16 v15, 0x3f800000    # 1.0f

    sub-float v10, v15, v10

    iget-object v7, v1, Lru/stalker/soc/ModelView$Render;->this$0:Lru/stalker/soc/ModelView;

    invoke-static {v7}, Lru/stalker/soc/ModelView;->-$$Nest$fgetintro(Lru/stalker/soc/ModelView;)F

    move-result v7

    sub-float v7, v15, v7

    mul-float/2addr v10, v7

    iget-object v7, v1, Lru/stalker/soc/ModelView$Render;->this$0:Lru/stalker/soc/ModelView;

    invoke-static {v7}, Lru/stalker/soc/ModelView;->-$$Nest$fgetintro(Lru/stalker/soc/ModelView;)F

    move-result v7

    sub-float v7, v15, v7

    mul-float/2addr v10, v7

    sub-float v7, v15, v10

    .line 295
    iget-object v8, v1, Lru/stalker/soc/ModelView$Render;->this$0:Lru/stalker/soc/ModelView;

    iget v8, v8, Lru/stalker/soc/ModelView;->yaw:F

    const/high16 v10, 0x420c0000    # 35.0f

    sub-float/2addr v15, v7

    mul-float/2addr v15, v10

    sub-float v15, v8, v15

    iget-object v8, v1, Lru/stalker/soc/ModelView$Render;->this$0:Lru/stalker/soc/ModelView;

    iget v8, v8, Lru/stalker/soc/ModelView;->pitch:F

    iget-object v10, v1, Lru/stalker/soc/ModelView$Render;->this$0:Lru/stalker/soc/ModelView;

    iget v10, v10, Lru/stalker/soc/ModelView;->zoom:F

    const v16, 0x3e0f5c29    # 0.14f

    mul-float v7, v7, v16

    const v16, 0x3f5c28f6    # 0.86f

    add-float v7, v7, v16

    mul-float v17, v10, v7

    iget-object v7, v1, Lru/stalker/soc/ModelView$Render;->this$0:Lru/stalker/soc/ModelView;

    iget v7, v7, Lru/stalker/soc/ModelView;->pan:F

    move/from16 v18, v7

    move/from16 v16, v8

    invoke-static/range {v13 .. v18}, Lru/stalker/soc/SkinViewNative;->view(JFFFF)V

    .line 296
    iget-object v7, v1, Lru/stalker/soc/ModelView$Render;->this$0:Lru/stalker/soc/ModelView;

    iget v7, v7, Lru/stalker/soc/ModelView;->accR:F

    iget-object v8, v1, Lru/stalker/soc/ModelView$Render;->this$0:Lru/stalker/soc/ModelView;

    iget v8, v8, Lru/stalker/soc/ModelView;->accG:F

    iget-object v10, v1, Lru/stalker/soc/ModelView$Render;->this$0:Lru/stalker/soc/ModelView;

    iget v10, v10, Lru/stalker/soc/ModelView;->accB:F

    invoke-static {v13, v14, v7, v8, v10}, Lru/stalker/soc/SkinViewNative;->accent(JFFF)V

    .line 297
    iget-object v7, v1, Lru/stalker/soc/ModelView$Render;->this$0:Lru/stalker/soc/ModelView;

    iget v7, v7, Lru/stalker/soc/ModelView;->weapon:I

    invoke-static {v13, v14, v7}, Lru/stalker/soc/SkinViewNative;->weapon(JI)V

    .line 298
    aget v7, v6, v0

    aget v8, v4, v0

    invoke-static {v13, v14, v7, v8, v9}, Lru/stalker/soc/SkinViewNative;->draw(JIIF)Z

    move-result v7

    .line 299
    invoke-static {v2, v3}, Landroid/opengl/EGL14;->eglSwapBuffers(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;)Z

    if-eqz v7, :cond_7

    .line 300
    iget-object v7, v1, Lru/stalker/soc/ModelView$Render;->this$0:Lru/stalker/soc/ModelView;

    invoke-static {v7}, Lru/stalker/soc/ModelView;->-$$Nest$fgetwaitShow(Lru/stalker/soc/ModelView;)Z

    move-result v7

    if-eqz v7, :cond_7

    .line 301
    iget-object v7, v1, Lru/stalker/soc/ModelView$Render;->this$0:Lru/stalker/soc/ModelView;

    invoke-static {v7, v0}, Lru/stalker/soc/ModelView;->-$$Nest$fputwaitShow(Lru/stalker/soc/ModelView;Z)V

    .line 302
    iget-object v7, v1, Lru/stalker/soc/ModelView$Render;->this$0:Lru/stalker/soc/ModelView;

    invoke-static {v7}, Lru/stalker/soc/ModelView;->-$$Nest$fgetui(Lru/stalker/soc/ModelView;)Landroid/os/Handler;

    move-result-object v7

    new-instance v8, Lru/stalker/soc/ModelView$Render$$ExternalSyntheticLambda4;

    invoke-direct {v8, v1}, Lru/stalker/soc/ModelView$Render$$ExternalSyntheticLambda4;-><init>(Lru/stalker/soc/ModelView$Render;)V

    invoke-virtual {v7, v8}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    .line 305
    :cond_7
    invoke-static {}, Ljava/lang/System;->nanoTime()J

    move-result-wide v7

    sub-long/2addr v7, v11

    const-wide/32 v9, 0xf4240

    div-long/2addr v7, v9

    .line 306
    iget-object v9, v1, Lru/stalker/soc/ModelView$Render;->this$0:Lru/stalker/soc/ModelView;

    iget v9, v9, Lru/stalker/soc/ModelView;->fps:I

    const/16 v10, 0xf

    invoke-static {v10, v9}, Ljava/lang/Math;->max(II)I

    move-result v9

    const/16 v10, 0x3e8

    div-int/2addr v10, v9

    int-to-long v9, v10

    cmp-long v13, v7, v9

    if-gez v13, :cond_8

    sub-long/2addr v9, v7

    .line 308
    :try_start_1
    invoke-static {v9, v10}, Ljava/lang/Thread;->sleep(J)V
    :try_end_1
    .catch Ljava/lang/InterruptedException; {:try_start_1 .. :try_end_1} :catch_1

    :catch_1
    :cond_8
    move-wide v9, v11

    const-wide/16 v7, 0x0

    goto/16 :goto_0

    .line 276
    :cond_9
    :goto_3
    iget-object v7, v1, Lru/stalker/soc/ModelView$Render;->lock:Ljava/lang/Object;

    monitor-enter v7

    .line 277
    :try_start_2
    iget-object v8, v1, Lru/stalker/soc/ModelView$Render;->lock:Ljava/lang/Object;

    const-wide/16 v9, 0xfa

    invoke-virtual {v8, v9, v10}, Ljava/lang/Object;->wait(J)V
    :try_end_2
    .catch Ljava/lang/InterruptedException; {:try_start_2 .. :try_end_2} :catch_2
    .catchall {:try_start_2 .. :try_end_2} :catchall_0

    goto :goto_4

    :catchall_0
    move-exception v0

    goto :goto_5

    .line 278
    :catch_2
    :goto_4
    :try_start_3
    monitor-exit v7

    const-wide/16 v7, 0x0

    const-wide/16 v9, 0x0

    goto/16 :goto_0

    :goto_5
    monitor-exit v7
    :try_end_3
    .catchall {:try_start_3 .. :try_end_3} :catchall_0

    throw v0

    .line 311
    :cond_a
    :goto_6
    iget-object v0, v1, Lru/stalker/soc/ModelView$Render;->this$0:Lru/stalker/soc/ModelView;

    invoke-static {v0}, Lru/stalker/soc/ModelView;->-$$Nest$fgeth(Lru/stalker/soc/ModelView;)J

    move-result-wide v6

    invoke-static {v6, v7}, Lru/stalker/soc/SkinViewNative;->glRelease(J)V

    .line 312
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    sget-object v4, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    sget-object v6, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    invoke-static {v2, v0, v4, v6}, Landroid/opengl/EGL14;->eglMakeCurrent(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;Landroid/opengl/EGLSurface;Landroid/opengl/EGLContext;)Z

    .line 313
    invoke-static {v2, v3}, Landroid/opengl/EGL14;->eglDestroySurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;)Z

    .line 314
    invoke-static {v2, v5}, Landroid/opengl/EGL14;->eglDestroyContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLContext;)Z

    return-void

    .line 263
    :cond_b
    :goto_7
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_SURFACE:Landroid/opengl/EGLSurface;

    if-eq v3, v0, :cond_c

    invoke-static {v2, v3}, Landroid/opengl/EGL14;->eglDestroySurface(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLSurface;)Z

    .line 264
    :cond_c
    sget-object v0, Landroid/opengl/EGL14;->EGL_NO_CONTEXT:Landroid/opengl/EGLContext;

    if-eq v5, v0, :cond_d

    invoke-static {v2, v5}, Landroid/opengl/EGL14;->eglDestroyContext(Landroid/opengl/EGLDisplay;Landroid/opengl/EGLContext;)Z

    .line 265
    :cond_d
    iget-object v0, v1, Lru/stalker/soc/ModelView$Render;->this$0:Lru/stalker/soc/ModelView;

    invoke-static {v0}, Lru/stalker/soc/ModelView;->-$$Nest$fgetui(Lru/stalker/soc/ModelView;)Landroid/os/Handler;

    move-result-object v0

    new-instance v2, Lru/stalker/soc/ModelView$Render$$ExternalSyntheticLambda2;

    invoke-direct {v2, v1}, Lru/stalker/soc/ModelView$Render$$ExternalSyntheticLambda2;-><init>(Lru/stalker/soc/ModelView$Render;)V

    invoke-virtual {v0, v2}, Landroid/os/Handler;->post(Ljava/lang/Runnable;)Z

    return-void
.end method

.method wake()V
    .locals 2

    .line 250
    iget-object v0, p0, Lru/stalker/soc/ModelView$Render;->lock:Ljava/lang/Object;

    monitor-enter v0

    :try_start_0
    iget-object v1, p0, Lru/stalker/soc/ModelView$Render;->lock:Ljava/lang/Object;

    invoke-virtual {v1}, Ljava/lang/Object;->notifyAll()V

    monitor-exit v0

    return-void

    :catchall_0
    move-exception v1

    monitor-exit v0
    :try_end_0
    .catchall {:try_start_0 .. :try_end_0} :catchall_0

    throw v1
.end method
