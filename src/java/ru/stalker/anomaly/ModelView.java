package ru.stalker.anomaly;

import android.content.Context;
import android.graphics.SurfaceTexture;
import android.opengl.EGL14;
import android.opengl.EGLConfig;
import android.opengl.EGLContext;
import android.opengl.EGLDisplay;
import android.opengl.EGLSurface;
import android.os.Handler;
import android.os.Looper;
import android.view.GestureDetector;
import android.view.MotionEvent;
import android.view.ScaleGestureDetector;
import android.view.TextureView;
import android.view.View;
import java.io.File;
import java.util.concurrent.ExecutorService;
import java.util.concurrent.Executors;
import java.util.function.Supplier;
import ru.stalker.anomaly.ModelView;

/* loaded from: classes.dex */
final class ModelView extends TextureView implements TextureView.SurfaceTextureListener {
    private static final ExecutorService IO = Executors.newSingleThreadExecutor();
    private static volatile boolean itemOk = true;
    private static Boolean mounted;
    volatile float accB;
    volatile float accG;
    volatile float accR;
    volatile boolean autoSpin;
    volatile float baseYaw;
    private volatile boolean dragging;
    volatile int fps;
    private final Supplier<File> gameDir;
    private int generation;
    private volatile long h;
    volatile boolean interactive;
    private volatile float intro;
    volatile boolean item;
    private Listener listener;
    volatile float pan;
    private volatile boolean paused;
    volatile float pitch;
    private volatile float spin;
    private Render thread;
    private volatile long touchAt;
    volatile boolean transparent;
    private final Handler ui;
    private volatile boolean visible;
    private String visual;
    private volatile boolean waitShow;
    volatile int weapon;
    volatile float yaw;
    volatile float zoom;
    volatile float zoomTarget;

    interface Listener {
        void shown(String str);
    }

    static /* synthetic */ File lambda$new$0(File file) {
        return file;
    }

    @Override // android.view.TextureView.SurfaceTextureListener
    public void onSurfaceTextureSizeChanged(SurfaceTexture surfaceTexture, int i, int i2) {
    }

    @Override // android.view.TextureView.SurfaceTextureListener
    public void onSurfaceTextureUpdated(SurfaceTexture surfaceTexture) {
    }

    ModelView(Context context, final File file) {
        this(context, (Supplier<File>) new Supplier() { // from class: ru.stalker.anomaly.ModelView$$ExternalSyntheticLambda3
            @Override // java.util.function.Supplier
            public final Object get() {
                return ModelView.lambda$new$0(file);
            }
        });
    }

    ModelView(Context context, Supplier<File> supplier) {
        super(context);
        this.ui = new Handler(Looper.getMainLooper());
        this.yaw = 20.0f;
        this.pitch = 6.0f;
        this.zoom = 1.0f;
        this.zoomTarget = 1.0f;
        this.baseYaw = 20.0f;
        this.accR = 0.9f;
        this.accG = 0.55f;
        this.accB = 0.15f;
        this.weapon = 2;
        this.autoSpin = true;
        this.interactive = true;
        this.fps = 60;
        this.intro = 1.0f;
        this.gameDir = supplier;
        this.h = SkinViewNative.OK ? SkinViewNative.create() : 0L;
        setOpaque(false);
        setSurfaceTextureListener(this);
        touch();
    }

    boolean supported() {
        return this.h != 0;
    }

    void setListener(Listener listener) {
        this.listener = listener;
    }

    void show(String str) {
        this.visual = str;
        request();
    }

    void setAccent(int i) {
        this.accR = ((i >> 16) & 255) / 255.0f;
        this.accG = ((i >> 8) & 255) / 255.0f;
        this.accB = (i & 255) / 255.0f;
    }

    void setPaused(boolean z) {
        this.paused = z;
        Render render = this.thread;
        if (render == null || z) {
            return;
        }
        render.wake();
    }

    void release() {
        stopThread();
        final long j = this.h;
        this.h = 0L;
        if (j != 0) {
            IO.execute(new Runnable() { // from class: ru.stalker.anomaly.ModelView$$ExternalSyntheticLambda2
                @Override // java.lang.Runnable
                public final void run() {
                    SkinViewNative.destroy(j);
                }
            });
        }
    }

    /* JADX INFO: Access modifiers changed from: private */
    public void request() {
        Render render;
        final String str = this.visual;
        if (str == null || this.h == 0 || (render = this.thread) == null || !render.ready) {
            return;
        }
        final int i = this.generation + 1;
        this.generation = i;
        final long j = this.h;
        IO.execute(new Runnable() { // from class: ru.stalker.anomaly.ModelView$$ExternalSyntheticLambda4
            @Override // java.lang.Runnable
            public final void run() {
                ModelView.this.m724lambda$request$3$rustalkeranomalyModelView(str, j, i);
            }
        });
    }

    /* renamed from: lambda$request$3$ru-stalker-anomaly-ModelView, reason: not valid java name */
    /* synthetic */ void m724lambda$request$3$rustalkeranomalyModelView(String str, long j, final int i) {
        final String load = load(str, j);
        this.ui.post(new Runnable() { // from class: ru.stalker.anomaly.ModelView$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                ModelView.this.m723lambda$request$2$rustalkeranomalyModelView(i, load);
            }
        });
    }

    /* renamed from: lambda$request$2$ru-stalker-anomaly-ModelView, reason: not valid java name */
    /* synthetic */ void m723lambda$request$2$rustalkeranomalyModelView(int i, String str) {
        if (i != this.generation) {
            return;
        }
        if (str != null) {
            Listener listener = this.listener;
            if (listener != null) {
                listener.shown(str);
                return;
            }
            return;
        }
        this.intro = 0.0f;
        this.yaw = this.baseYaw;
        this.zoom = 1.0f;
        this.zoomTarget = 1.0f;
        this.spin = 0.0f;
        this.touchAt = System.currentTimeMillis();
        this.waitShow = true;
    }

    private String load(String str, long j) {
        Boolean valueOf;
        synchronized (ModelView.class) {
            File file = this.gameDir.get();
            valueOf = Boolean.valueOf(file != null && file.isDirectory() && SkinViewNative.mount(file.getAbsolutePath()));
            mounted = valueOf;
        }
        if (!valueOf.booleanValue()) {
            return "3D-МОДЕЛЬ БЕРЁТСЯ ИЗ ФАЙЛОВ ИГРЫ — СКОПИРУЙТЕ ИГРУ, И БОЕЦ ОЖИВЁТ";
        }
        String prepare = SkinViewNative.prepare(j, str);
        if (prepare == null) {
            return null;
        }
        return "НЕ УДАЛОСЬ ОТКРЫТЬ МОДЕЛЬ: " + prepare.toUpperCase(SocialViews.RU);
    }

    @Override // android.view.TextureView.SurfaceTextureListener
    public void onSurfaceTextureAvailable(SurfaceTexture surfaceTexture, int i, int i2) {
        if (this.h == 0) {
            return;
        }
        updateVisible();
        Render render = new Render(surfaceTexture);
        this.thread = render;
        render.start();
    }

    @Override // android.view.TextureView.SurfaceTextureListener
    public boolean onSurfaceTextureDestroyed(SurfaceTexture surfaceTexture) {
        stopThread();
        return true;
    }

    @Override // android.view.TextureView, android.view.View
    protected void onVisibilityChanged(View view, int i) {
        super.onVisibilityChanged(view, i);
        updateVisible();
    }

    @Override // android.view.View
    protected void onWindowVisibilityChanged(int i) {
        super.onWindowVisibilityChanged(i);
        updateVisible();
    }

    @Override // android.view.TextureView, android.view.View
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        updateVisible();
    }

    private void updateVisible() {
        this.visible = isShown() && getWindowVisibility() == 0;
        Render render = this.thread;
        if (render != null) {
            render.wake();
        }
    }

    private void stopThread() {
        Render render = this.thread;
        this.thread = null;
        if (render == null) {
            return;
        }
        render.quit = true;
        render.wake();
        try {
            render.join(1500L);
        } catch (InterruptedException unused) {
        }
    }

    private void touch() {
        final float f = 160.0f / getResources().getDisplayMetrics().densityDpi;
        final GestureDetector gestureDetector = new GestureDetector(getContext(), new GestureDetector.SimpleOnGestureListener() { // from class: ru.stalker.anomaly.ModelView.1
            @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnGestureListener
            public boolean onDown(MotionEvent motionEvent) {
                ModelView.this.spin = 0.0f;
                ModelView.this.touchAt = System.currentTimeMillis();
                return true;
            }

            @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnGestureListener
            public boolean onScroll(MotionEvent motionEvent, MotionEvent motionEvent2, float f2, float f3) {
                if (motionEvent2.getPointerCount() > 1) {
                    return false;
                }
                ModelView.this.yaw -= (f2 * 0.42f) * f;
                ModelView modelView = ModelView.this;
                modelView.pitch = Math.max(-8.0f, Math.min(32.0f, modelView.pitch + (f3 * 0.22f * f)));
                ModelView.this.touchAt = System.currentTimeMillis();
                return true;
            }

            @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnGestureListener
            public boolean onFling(MotionEvent motionEvent, MotionEvent motionEvent2, float f2, float f3) {
                ModelView.this.spin = Math.max(-720.0f, Math.min(720.0f, f2 * 0.42f * f));
                return true;
            }

            @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnDoubleTapListener
            public boolean onSingleTapConfirmed(MotionEvent motionEvent) {
                return ModelView.this.performClick();
            }

            @Override // android.view.GestureDetector.SimpleOnGestureListener, android.view.GestureDetector.OnDoubleTapListener
            public boolean onDoubleTap(MotionEvent motionEvent) {
                ModelView modelView = ModelView.this;
                modelView.zoomTarget = modelView.zoomTarget > 1.4f ? 1.0f : 2.2f;
                ModelView.this.touchAt = System.currentTimeMillis();
                return true;
            }
        });
        final ScaleGestureDetector scaleGestureDetector = new ScaleGestureDetector(getContext(), new ScaleGestureDetector.SimpleOnScaleGestureListener() { // from class: ru.stalker.anomaly.ModelView.2
            @Override // android.view.ScaleGestureDetector.SimpleOnScaleGestureListener, android.view.ScaleGestureDetector.OnScaleGestureListener
            public boolean onScale(ScaleGestureDetector scaleGestureDetector2) {
                ModelView modelView = ModelView.this;
                float max = Math.max(0.85f, Math.min(2.6f, modelView.zoom * scaleGestureDetector2.getScaleFactor()));
                modelView.zoom = max;
                modelView.zoomTarget = max;
                ModelView.this.touchAt = System.currentTimeMillis();
                return true;
            }
        });
        setOnTouchListener(new View.OnTouchListener() { // from class: ru.stalker.anomaly.ModelView$$ExternalSyntheticLambda0
            @Override // android.view.View.OnTouchListener
            public final boolean onTouch(View view, MotionEvent motionEvent) {
                return ModelView.this.m725lambda$touch$4$rustalkeranomalyModelView(scaleGestureDetector, gestureDetector, view, motionEvent);
            }
        });
    }

    /* renamed from: lambda$touch$4$ru-stalker-anomaly-ModelView, reason: not valid java name */
    /* synthetic */ boolean m725lambda$touch$4$rustalkeranomalyModelView(ScaleGestureDetector scaleGestureDetector, GestureDetector gestureDetector, View view, MotionEvent motionEvent) {
        if (!this.interactive) {
            return false;
        }
        scaleGestureDetector.onTouchEvent(motionEvent);
        gestureDetector.onTouchEvent(motionEvent);
        int actionMasked = motionEvent.getActionMasked();
        this.dragging = actionMasked == 0 || actionMasked == 2;
        if (actionMasked == 1 || actionMasked == 3) {
            this.dragging = false;
        }
        if (actionMasked == 0 && getParent() != null) {
            getParent().requestDisallowInterceptTouchEvent(true);
        }
        return true;
    }

    /* JADX INFO: Access modifiers changed from: private */
    final class Render extends Thread {
        private final Object lock;
        volatile boolean quit;
        volatile boolean ready;
        private final SurfaceTexture st;

        Render(SurfaceTexture surfaceTexture) {
            super("skinview");
            this.lock = new Object();
            this.st = surfaceTexture;
        }

        void wake() {
            synchronized (this.lock) {
                this.lock.notifyAll();
            }
        }

        @Override // java.lang.Thread, java.lang.Runnable
        public void run() {
            EGLDisplay eglGetDisplay = EGL14.eglGetDisplay(0);
            int[] iArr = new int[2];
            if (!EGL14.eglInitialize(eglGetDisplay, iArr, 0, iArr, 1)) {
                ModelView.this.ui.post(new Runnable() { // from class: ru.stalker.anomaly.ModelView$Render$$ExternalSyntheticLambda0
                    @Override // java.lang.Runnable
                    public final void run() {
                        ModelView.Render.this.m726lambda$run$0$rustalkeranomalyModelView$Render();
                    }
                });
                return;
            }
            EGLConfig choose = choose(eglGetDisplay);
            if (choose == null) {
                ModelView.this.ui.post(new Runnable() { // from class: ru.stalker.anomaly.ModelView$Render$$ExternalSyntheticLambda1
                    @Override // java.lang.Runnable
                    public final void run() {
                        ModelView.Render.this.m727lambda$run$1$rustalkeranomalyModelView$Render();
                    }
                });
                return;
            }
            EGLContext eglCreateContext = EGL14.eglCreateContext(eglGetDisplay, choose, EGL14.EGL_NO_CONTEXT, new int[]{12440, 3, 12344}, 0);
            EGLSurface eglCreateWindowSurface = EGL14.eglCreateWindowSurface(eglGetDisplay, choose, this.st, new int[]{12344}, 0);
            if (eglCreateContext == EGL14.EGL_NO_CONTEXT || eglCreateWindowSurface == EGL14.EGL_NO_SURFACE || !EGL14.eglMakeCurrent(eglGetDisplay, eglCreateWindowSurface, eglCreateWindowSurface, eglCreateContext)) {
                if (eglCreateWindowSurface != EGL14.EGL_NO_SURFACE) {
                    EGL14.eglDestroySurface(eglGetDisplay, eglCreateWindowSurface);
                }
                if (eglCreateContext != EGL14.EGL_NO_CONTEXT) {
                    EGL14.eglDestroyContext(eglGetDisplay, eglCreateContext);
                }
                ModelView.this.ui.post(new Runnable() { // from class: ru.stalker.anomaly.ModelView$Render$$ExternalSyntheticLambda2
                    @Override // java.lang.Runnable
                    public final void run() {
                        ModelView.Render.this.m728lambda$run$2$rustalkeranomalyModelView$Render();
                    }
                });
                return;
            }
            SkinViewNative.glInit(ModelView.this.h);
            this.ready = true;
            Handler handler = ModelView.this.ui;
            final ModelView modelView = ModelView.this;
            handler.post(new Runnable() { // from class: ru.stalker.anomaly.ModelView$Render$$ExternalSyntheticLambda3
                @Override // java.lang.Runnable
                public final void run() {
                    ModelView.this.request();
                }
            });
            int[] iArr2 = new int[1];
            int[] iArr3 = new int[1];
            long j = 0;
            long j2 = 0;
            while (!this.quit) {
                if (ModelView.this.paused || !ModelView.this.visible) {
                    synchronized (this.lock) {
                        try {
                            this.lock.wait(250L);
                        } catch (InterruptedException unused) {
                        }
                    }
                    j = 0;
                    j2 = 0;
                } else {
                    long nanoTime = System.nanoTime();
                    float min = j2 == j ? 0.0f : Math.min(0.1f, (nanoTime - j2) / 1.0E9f);
                    step(min);
                    long j3 = ModelView.this.h;
                    if (j3 == j) {
                        break;
                    }
                    EGL14.eglQuerySurface(eglGetDisplay, eglCreateWindowSurface, 12375, iArr2, 0);
                    EGL14.eglQuerySurface(eglGetDisplay, eglCreateWindowSurface, 12374, iArr3, 0);
                    SkinViewNative.transparent(j3, ModelView.this.transparent);
                    if (ModelView.itemOk) {
                        try {
                            SkinViewNative.item(j3, ModelView.this.item);
                        } catch (UnsatisfiedLinkError unused2) {
                            ModelView.itemOk = false;
                        }
                    }
                    float f = 1.0f - (((1.0f - ModelView.this.intro) * (1.0f - ModelView.this.intro)) * (1.0f - ModelView.this.intro));
                    SkinViewNative.view(j3, ModelView.this.yaw - ((1.0f - f) * 35.0f), ModelView.this.pitch, ModelView.this.zoom * ((f * 0.14f) + 0.86f), ModelView.this.pan);
                    SkinViewNative.accent(j3, ModelView.this.accR, ModelView.this.accG, ModelView.this.accB);
                    SkinViewNative.weapon(j3, ModelView.this.weapon);
                    boolean draw = SkinViewNative.draw(j3, iArr2[0], iArr3[0], min);
                    EGL14.eglSwapBuffers(eglGetDisplay, eglCreateWindowSurface);
                    if (draw && ModelView.this.waitShow) {
                        ModelView.this.waitShow = false;
                        ModelView.this.ui.post(new Runnable() { // from class: ru.stalker.anomaly.ModelView$Render$$ExternalSyntheticLambda4
                            @Override // java.lang.Runnable
                            public final void run() {
                                ModelView.Render.this.m729lambda$run$4$rustalkeranomalyModelView$Render();
                            }
                        });
                    }
                    long nanoTime2 = (System.nanoTime() - nanoTime) / 1000000;
                    long max = 1000 / Math.max(15, ModelView.this.fps);
                    if (nanoTime2 < max) {
                        try {
                            Thread.sleep(max - nanoTime2);
                        } catch (InterruptedException unused3) {
                        }
                    }
                    j2 = nanoTime;
                    j = 0;
                }
            }
            SkinViewNative.glRelease(ModelView.this.h);
            EGL14.eglMakeCurrent(eglGetDisplay, EGL14.EGL_NO_SURFACE, EGL14.EGL_NO_SURFACE, EGL14.EGL_NO_CONTEXT);
            EGL14.eglDestroySurface(eglGetDisplay, eglCreateWindowSurface);
            EGL14.eglDestroyContext(eglGetDisplay, eglCreateContext);
        }

        /* renamed from: lambda$run$0$ru-stalker-anomaly-ModelView$Render, reason: not valid java name */
        /* synthetic */ void m726lambda$run$0$rustalkeranomalyModelView$Render() {
            if (ModelView.this.listener != null) {
                ModelView.this.listener.shown("3D-ПРОСМОТР НЕДОСТУПЕН НА ЭТОМ ТЕЛЕФОНЕ");
            }
        }

        /* renamed from: lambda$run$1$ru-stalker-anomaly-ModelView$Render, reason: not valid java name */
        /* synthetic */ void m727lambda$run$1$rustalkeranomalyModelView$Render() {
            if (ModelView.this.listener != null) {
                ModelView.this.listener.shown("3D-ПРОСМОТР НЕДОСТУПЕН НА ЭТОМ ТЕЛЕФОНЕ");
            }
        }

        /* renamed from: lambda$run$2$ru-stalker-anomaly-ModelView$Render, reason: not valid java name */
        /* synthetic */ void m728lambda$run$2$rustalkeranomalyModelView$Render() {
            if (ModelView.this.listener != null) {
                ModelView.this.listener.shown("3D-ПРОСМОТР НЕДОСТУПЕН НА ЭТОМ ТЕЛЕФОНЕ");
            }
        }

        /* renamed from: lambda$run$4$ru-stalker-anomaly-ModelView$Render, reason: not valid java name */
        /* synthetic */ void m729lambda$run$4$rustalkeranomalyModelView$Render() {
            if (ModelView.this.listener != null) {
                ModelView.this.listener.shown(null);
            }
        }

        private void step(float f) {
            if (ModelView.this.intro < 1.0f) {
                ModelView modelView = ModelView.this;
                modelView.intro = Math.min(1.0f, modelView.intro + (f / 0.9f));
            }
            if (!ModelView.this.dragging) {
                if (Math.abs(ModelView.this.spin) > 1.0f) {
                    ModelView.this.yaw += ModelView.this.spin * f;
                    ModelView.this.spin *= (float) Math.pow(0.22d, f);
                } else if (ModelView.this.autoSpin && System.currentTimeMillis() - ModelView.this.touchAt > 4000) {
                    ModelView.this.yaw += 11.0f * f;
                }
            }
            ModelView.this.zoom += (ModelView.this.zoomTarget - ModelView.this.zoom) * Math.min(1.0f, f * 8.0f);
        }

        private EGLConfig choose(EGLDisplay eGLDisplay) {
            int[][] iArr = {new int[]{12324, 8, 12323, 8, 12322, 8, 12321, 8, 12325, 24, 12352, 64, 12338, 1, 12337, 4, 12344}, new int[]{12324, 8, 12323, 8, 12322, 8, 12321, 8, 12325, 24, 12352, 64, 12344}, new int[]{12324, 8, 12323, 8, 12322, 8, 12321, 8, 12325, 16, 12352, 64, 12344}};
            int i = 0;
            while (i < 3) {
                EGLConfig[] eGLConfigArr = new EGLConfig[1];
                int[] iArr2 = new int[1];
                EGLDisplay eGLDisplay2 = eGLDisplay;
                if (EGL14.eglChooseConfig(eGLDisplay2, iArr[i], 0, eGLConfigArr, 0, 1, iArr2, 0) && iArr2[0] > 0) {
                    return eGLConfigArr[0];
                }
                i++;
                eGLDisplay = eGLDisplay2;
            }
            return null;
        }
    }
}
