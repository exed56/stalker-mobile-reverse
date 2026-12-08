package ru.stalker.ns;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.LinearGradient;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.RadialGradient;
import android.graphics.Shader;
import android.os.SystemClock;
import android.view.View;
import java.util.Random;

/* loaded from: classes.dex */
final class MenuBackdrop extends View {
    static final int BG = -16053496;
    private static final int EMBERS = 22;
    private static final long FADE = 2600;
    private static final long HOLD = 16000;
    private static final float ZOOM = 0.07f;
    private final Bitmap[] bmp;
    private final Paint ember;
    private int emberScene;
    private int emberSrc;
    private float emberX;
    private float emberY;
    private final float[] evx;
    private final float[] evy;
    private final float[] ex;
    private final float[] ey;
    private int generation;
    private final Paint glow;
    private long lastFrame;
    private final float[] life;
    private final Matrix m;
    private final float[] maxLife;
    private final Paint paint;
    private final float[] pt;
    private final Random rnd;
    private boolean running;
    private final Paint shade;
    private long shownAt;
    private final float[] size;
    private final long start;
    private final Runnable tick;
    private final Paint vignette;
    private static final int[] SCENES = {ru.stalker.soc.R.drawable.ns__scene_a, ru.stalker.soc.R.drawable.ns__scene_b, ru.stalker.soc.R.drawable.ns__scene_c};
    private static final float[][] FIRES = {new float[]{0.35f, 0.788f, 0.3f}, new float[]{0.224f, 0.834f, 0.26f, 0.074f, 0.747f, 0.1f}, new float[]{0.195f, 0.722f, 0.17f}};

    MenuBackdrop(Context context) {
        super(context);
        this.bmp = new Bitmap[SCENES.length];
        this.paint = new Paint(2);
        this.shade = new Paint();
        this.vignette = new Paint();
        this.glow = new Paint(1);
        Paint paint = new Paint(1);
        this.ember = paint;
        this.m = new Matrix();
        this.pt = new float[2];
        this.ex = new float[EMBERS];
        this.ey = new float[EMBERS];
        this.evx = new float[EMBERS];
        this.evy = new float[EMBERS];
        this.life = new float[EMBERS];
        this.maxLife = new float[EMBERS];
        this.size = new float[EMBERS];
        this.rnd = new Random(7L);
        this.start = SystemClock.uptimeMillis();
        this.emberScene = -1;
        this.emberSrc = -1;
        this.tick = new Runnable() { // from class: ru.stalker.ns.MenuBackdrop$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                MenuBackdrop.this.invalidate();
            }
        };
        paint.setColor(-10672);
    }

    private void load() {
        final int i = this.generation + 1;
        this.generation = i;
        new Thread(new Runnable() { // from class: ru.stalker.ns.MenuBackdrop$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                MenuBackdrop.this.m6391lambda$load$1$rustalkernsMenuBackdrop(i);
            }
        }, "menu-backdrop").start();
    }

    /* renamed from: lambda$load$1$ru-stalker-ns-MenuBackdrop, reason: not valid java name */
    /* synthetic */ void m6391lambda$load$1$rustalkernsMenuBackdrop(final int i) {
        BitmapFactory.Options options = new BitmapFactory.Options();
        final int i2 = 0;
        options.inScaled = false;
        while (true) {
            int[] iArr = SCENES;
            if (i2 >= iArr.length) {
                return;
            }
            final Bitmap decodeResource = BitmapFactory.decodeResource(getResources(), iArr[i2], options);
            post(new Runnable() { // from class: ru.stalker.ns.MenuBackdrop$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    MenuBackdrop.this.m6390lambda$load$0$rustalkernsMenuBackdrop(i, decodeResource, i2);
                }
            });
            i2++;
        }
    }

    /* renamed from: lambda$load$0$ru-stalker-ns-MenuBackdrop, reason: not valid java name */
    /* synthetic */ void m6390lambda$load$0$rustalkernsMenuBackdrop(int i, Bitmap bitmap, int i2) {
        if (i != this.generation || !this.running) {
            if (bitmap != null) {
                bitmap.recycle();
            }
        } else {
            this.bmp[i2] = bitmap;
            if (i2 == 0) {
                this.shownAt = SystemClock.uptimeMillis();
            }
            invalidate();
        }
    }

    private void release() {
        this.generation++;
        removeCallbacks(this.tick);
        this.emberSrc = -1;
        this.emberScene = -1;
        int i = 0;
        while (true) {
            Bitmap[] bitmapArr = this.bmp;
            if (i >= bitmapArr.length) {
                return;
            }
            bitmapArr[i] = null;
            i++;
        }
    }

    @Override // android.view.View
    protected void onSizeChanged(int i, int i2, int i3, int i4) {
        float f = i;
        this.shade.setShader(new LinearGradient(f * 0.46f, 0.0f, f, 0.0f, new int[]{723720, -1727329528, -670364920}, new float[]{0.0f, 0.38f, 1.0f}, Shader.TileMode.CLAMP));
        this.vignette.setShader(new RadialGradient(f * 0.32f, i2 * 0.48f, Math.max(i, i2) * 0.75f, new int[]{0, 0, -1342177280}, new float[]{0.0f, 0.5f, 1.0f}, Shader.TileMode.CLAMP));
        this.glow.setShader(new RadialGradient(0.0f, 0.0f, 1.0f, new int[]{-11974, 1728014874, 16732160}, new float[]{0.0f, 0.35f, 1.0f}, Shader.TileMode.CLAMP));
    }

    private void sceneMatrix(int i, float f) {
        Bitmap bitmap = this.bmp[i];
        int width = getWidth();
        float height = getHeight();
        float max = Math.max(width / bitmap.getWidth(), height / bitmap.getHeight());
        float height2 = (height - (bitmap.getHeight() * max)) / 2.0f;
        this.m.setScale(max, max);
        this.m.postTranslate(0.0f, height2);
        float[][] fArr = FIRES;
        float width2 = fArr[i][0] * bitmap.getWidth() * max;
        float height3 = height2 + (fArr[i][1] * bitmap.getHeight() * max);
        float min = (Math.min(1.0f, f / 18600.0f) * ZOOM) + 1.0f;
        this.m.postScale(min, min, width2, height3);
    }

    private void drawScene(Canvas canvas, int i, float f, int i2, float f2) {
        if (this.bmp[i] == null) {
            return;
        }
        sceneMatrix(i, f);
        this.paint.setAlpha(i2);
        canvas.drawBitmap(this.bmp[i], this.m, this.paint);
        int height = getHeight();
        float[] fArr = FIRES[i];
        int i3 = 0;
        while (true) {
            int i4 = i3 + 2;
            if (i4 >= fArr.length) {
                return;
            }
            this.pt[0] = fArr[i3] * this.bmp[i].getWidth();
            this.pt[1] = fArr[i3 + 1] * this.bmp[i].getHeight();
            this.m.mapPoints(this.pt);
            double d = f2;
            double d2 = i3;
            float sin = (((float) Math.sin((7.3d * d) + d2)) * 0.18f) + 0.62f + (((float) Math.sin((13.7d * d) + 1.3d + d2)) * 0.11f) + (((float) Math.sin((d * 23.1d) + 0.4d)) * ZOOM);
            float f3 = fArr[i4] * height;
            this.glow.setAlpha(Math.max(0, Math.min(255, Math.round(((sin * 150.0f) * i2) / 255.0f))));
            canvas.save();
            float[] fArr2 = this.pt;
            canvas.translate(fArr2[0], fArr2[1]);
            canvas.scale(f3, f3);
            canvas.drawCircle(0.0f, 0.0f, 1.0f, this.glow);
            canvas.restore();
            if (i3 == 0 && i2 > 127) {
                float[] fArr3 = this.pt;
                this.emberX = fArr3[0];
                this.emberY = fArr3[1];
                this.emberSrc = i;
            }
            i3 += 3;
        }
    }

    private void spawn(int i, boolean z) {
        float height = getHeight();
        this.ex[i] = this.emberX + ((this.rnd.nextFloat() - 0.5f) * height * 0.05f);
        this.ey[i] = this.emberY - ((this.rnd.nextFloat() * height) * 0.02f);
        this.evx[i] = (this.rnd.nextFloat() - 0.5f) * height * 0.03f;
        this.evy[i] = (-((this.rnd.nextFloat() * 0.09f) + 0.05f)) * height;
        this.maxLife[i] = (this.rnd.nextFloat() * 1.8f) + 1.2f;
        this.life[i] = z ? this.rnd.nextFloat() * this.maxLife[i] : 0.0f;
        this.size[i] = height * ((this.rnd.nextFloat() * 0.0028f) + 0.0024f);
    }

    @Override // android.view.View
    protected void onDraw(Canvas canvas) {
        MenuBackdrop menuBackdrop;
        Canvas canvas2;
        int width = getWidth();
        int height = getHeight();
        canvas.drawColor(BG);
        long uptimeMillis = SystemClock.uptimeMillis();
        float min = this.lastFrame == 0 ? 0.0f : Math.min(0.1f, (uptimeMillis - r4) / 1000.0f);
        this.lastFrame = uptimeMillis;
        float f = (uptimeMillis - this.start) / 1000.0f;
        if (this.bmp[0] != null) {
            long j = uptimeMillis - this.shownAt;
            long j2 = j / HOLD;
            int length = (int) (j2 % r4.length);
            int length2 = (length + 1) % SCENES.length;
            long j3 = j % HOLD;
            int min2 = (int) Math.min(255L, (j * 255) / 1200);
            drawScene(canvas, length, j3 + (j >= HOLD ? 2600L : 0L), min2, f);
            if (j3 <= 13400 || this.bmp[length2] == null) {
                canvas2 = canvas;
            } else {
                long j4 = j3 - 13400;
                canvas2 = canvas;
                drawScene(canvas2, length2, j4, (int) ((j4 * 255) / FADE), f);
            }
            menuBackdrop = this;
            int i = menuBackdrop.emberSrc;
            if (i >= 0 && i != menuBackdrop.emberScene) {
                menuBackdrop.emberScene = i;
                for (int i2 = 0; i2 < EMBERS; i2++) {
                    menuBackdrop.spawn(i2, true);
                }
            }
            int i3 = 0;
            for (int i4 = EMBERS; i3 < i4 && menuBackdrop.emberScene >= 0; i4 = EMBERS) {
                float[] fArr = menuBackdrop.life;
                float f2 = fArr[i3] + min;
                fArr[i3] = f2;
                if (f2 >= menuBackdrop.maxLife[i3]) {
                    menuBackdrop.spawn(i3, false);
                }
                float f3 = menuBackdrop.life[i3] / menuBackdrop.maxLife[i3];
                float[] fArr2 = menuBackdrop.ex;
                fArr2[i3] = fArr2[i3] + ((menuBackdrop.evx[i3] + (((float) Math.sin((f * 2.1d) + i3)) * height * 0.012f)) * min);
                float[] fArr3 = menuBackdrop.ey;
                fArr3[i3] = fArr3[i3] + (menuBackdrop.evy[i3] * min);
                menuBackdrop.ember.setAlpha(Math.round(((((1.0f - f3) * 230.0f) * Math.min(1.0f, 6.0f * f3)) * min2) / 255.0f));
                canvas2.drawCircle(menuBackdrop.ex[i3], menuBackdrop.ey[i3], menuBackdrop.size[i3] * (1.2f - (0.6f * f3)), menuBackdrop.ember);
                i3++;
            }
        } else {
            menuBackdrop = this;
        }
        float f4 = width;
        float f5 = height;
        canvas.drawRect(0.0f, 0.0f, f4, f5, menuBackdrop.shade);
        canvas.drawRect(0.0f, 0.0f, f4, f5, menuBackdrop.vignette);
        if (menuBackdrop.running) {
            menuBackdrop.removeCallbacks(menuBackdrop.tick);
            menuBackdrop.postDelayed(menuBackdrop.tick, 33L);
        }
    }

    @Override // android.view.View
    protected void onWindowVisibilityChanged(int i) {
        super.onWindowVisibilityChanged(i);
        boolean z = i == 0;
        if (z && !this.running) {
            this.running = true;
            this.lastFrame = 0L;
            if (this.bmp[0] == null) {
                load();
            }
            invalidate();
            return;
        }
        if (z || !this.running) {
            return;
        }
        this.running = false;
        release();
    }

    @Override // android.view.View
    protected void onDetachedFromWindow() {
        this.running = false;
        release();
        super.onDetachedFromWindow();
    }
}
