package ru.stalker.anomaly;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.BitmapShader;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.LinearGradient;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.RadialGradient;
import android.graphics.Shader;
import android.os.SystemClock;
import android.view.View;
import java.util.Random;

/* loaded from: classes.dex */
final class ZoneBackdrop extends View {
    static final int BG = -16316406;
    private static final long FADE = 2400;
    static final int FX_DUSK = 0;
    static final int FX_EMISSION = 1;
    static final int FX_FOG = 3;
    static final int FX_NIGHT = 2;
    private static final long HOLD = 17000;
    private static final int MOTES = 42;
    private static final int SPARKS = 18;
    private final Bitmap[] bmp;
    private final Paint bolt;
    private final Path boltPath;
    private int current;
    private final Paint dot;
    private final Paint fill;
    private long flashAt;
    private final Paint fog;
    private Bitmap fogBmp;
    private int generation;
    private final Paint glow;
    private final Matrix gm;
    private final Paint grain;
    private Bitmap grainBmp;
    private BitmapShader grainShader;
    private long lastFrame;
    private int lastReported;
    private final Paint lines;
    private Listener listener;
    private final boolean[] loading;
    private final Matrix m;
    private final float[] mp;
    private final float[] ms;
    private final float[] mvx;
    private final float[] mvy;
    private final float[] mx;
    private final float[] my;
    private long nextFlash;
    private final Paint paint;
    private final float[] pt;
    private final Paint ray;
    private final Path rayPath;
    private final Random rnd;
    private boolean running;
    private long sceneStart;
    private final Paint scrimBottom;
    private final Paint scrimLeft;
    private final float[] sl;
    private final float[] svx;
    private final float[] svy;
    private final float[] sx;
    private final float[] sy;
    private final Runnable tick;
    private final Paint vignette;
    static final int[] SCENES = {ru.stalker.soc.R.drawable.anomaly__an_hero1, ru.stalker.soc.R.drawable.anomaly__an_hero2, ru.stalker.soc.R.drawable.anomaly__an_hero3};
    static final String[][] PLACES = {new String[]{"КОРДОН", "Пси-шторм · до укрытия далеко"}, new String[]{"ПРИПЯТЬ", "Небо горит фиолетовым · тихо"}, new String[]{"ПРИВАЛ У КОСТРА", "Ночь · гитара и байки"}};
    private static final int[] FX = {1, 1, 1};
    private static final float[][] FOCUS = {new float[]{0.758f, 0.165f}, new float[]{0.742f, 0.058f}, new float[]{0.463f, 0.175f}};

    interface Listener {
        void onScene(int i);
    }

    ZoneBackdrop(Context context) {
        super(context);
        int[] iArr = SCENES;
        this.bmp = new Bitmap[iArr.length];
        this.loading = new boolean[iArr.length];
        this.paint = new Paint(2);
        this.fill = new Paint();
        this.glow = new Paint(1);
        this.dot = new Paint(1);
        this.bolt = new Paint(1);
        this.grain = new Paint();
        this.fog = new Paint(2);
        this.scrimLeft = new Paint();
        this.scrimBottom = new Paint();
        this.vignette = new Paint();
        this.lines = new Paint();
        this.ray = new Paint(1);
        this.m = new Matrix();
        this.gm = new Matrix();
        this.pt = new float[2];
        this.mx = new float[MOTES];
        this.my = new float[MOTES];
        this.mvx = new float[MOTES];
        this.mvy = new float[MOTES];
        this.ms = new float[MOTES];
        this.mp = new float[MOTES];
        this.sx = new float[SPARKS];
        this.sy = new float[SPARKS];
        this.svx = new float[SPARKS];
        this.svy = new float[SPARKS];
        this.sl = new float[SPARKS];
        this.rnd = new Random();
        this.boltPath = new Path();
        this.rayPath = new Path();
        this.current = 0;
        this.lastReported = -1;
        this.flashAt = -100000L;
        this.tick = new Runnable() { // from class: ru.stalker.anomaly.ZoneBackdrop$$ExternalSyntheticLambda2
            @Override // java.lang.Runnable
            public final void run() {
                ZoneBackdrop.this.invalidate();
            }
        };
        this.current = (int) ((System.currentTimeMillis() / 60000) % iArr.length);
        for (int i = 0; i < MOTES; i++) {
            seedMote(i, true);
        }
        for (int i2 = 0; i2 < SPARKS; i2++) {
            this.sl[i2] = -1.0f;
        }
        this.bolt.setStyle(Paint.Style.STROKE);
        this.bolt.setStrokeCap(Paint.Cap.ROUND);
        this.bolt.setStrokeJoin(Paint.Join.ROUND);
    }

    void setListener(Listener listener) {
        int i;
        this.listener = listener;
        if (listener == null || (i = this.lastReported) < 0) {
            return;
        }
        listener.onScene(i);
    }

    int scene() {
        return this.current;
    }

    private void seedMote(int i, boolean z) {
        this.mx[i] = this.rnd.nextFloat();
        this.my[i] = z ? this.rnd.nextFloat() : 1.05f;
        this.mvx[i] = (this.rnd.nextFloat() * 0.01f) + 0.004f;
        this.mvy[i] = -((this.rnd.nextFloat() * 0.016f) + 0.006f);
        this.ms[i] = (this.rnd.nextFloat() * 1.8f) + 0.6f;
        this.mp[i] = this.rnd.nextFloat() * 6.28f;
    }

    private void makeTextures() {
        int i;
        boolean z;
        Random random = new Random(11L);
        int[] iArr = new int[25600];
        int i2 = 0;
        while (true) {
            i = 256;
            if (i2 >= 25600) {
                break;
            }
            int nextInt = random.nextInt(256);
            iArr[i2] = Color.argb(255, nextInt, nextInt, nextInt);
            i2++;
        }
        this.grainBmp = Bitmap.createBitmap(iArr, 160, 160, Bitmap.Config.ARGB_8888);
        this.grainShader = new BitmapShader(this.grainBmp, Shader.TileMode.REPEAT, Shader.TileMode.REPEAT);
        int i3 = 24576;
        float[] fArr = new float[24576];
        int i4 = 0;
        while (true) {
            if (i4 >= 4) {
                break;
            }
            int i5 = 32 >> i4;
            int i6 = (i / i5) + 2;
            int i7 = 96 / i5;
            int i8 = i7 + 2;
            int i9 = i6 * i8;
            float[] fArr2 = new float[i9];
            for (int i10 = 0; i10 < i9; i10++) {
                fArr2[i10] = random.nextFloat();
            }
            for (int i11 = 0; i11 < i6; i11++) {
                fArr2[((i7 + 1) * i6) + i11] = fArr2[i11];
            }
            int i12 = 0;
            while (true) {
                z = true;
                if (i12 >= i8) {
                    break;
                }
                fArr2[(r15 + i6) - 1] = fArr2[i12 * i6];
                i12++;
            }
            float f = 1.0f / (1 << i4);
            int i13 = 0;
            for (int i14 = 96; i13 < i14; i14 = 96) {
                int i15 = 0;
                while (i15 < i) {
                    boolean z2 = z;
                    float f2 = i5;
                    float f3 = i15 / f2;
                    float f4 = i13 / f2;
                    int i16 = (int) f3;
                    int i17 = (int) f4;
                    float f5 = f3 - i16;
                    float f6 = f4 - i17;
                    float f7 = f5 * f5 * (3.0f - (f5 * 2.0f));
                    float f8 = f6 * f6 * (3.0f - (f6 * 2.0f));
                    int i18 = (i17 * i6) + i16;
                    float f9 = fArr2[i18];
                    float f10 = fArr2[i18 + 1];
                    int i19 = ((i17 + 1) * i6) + i16;
                    float f11 = fArr2[i19];
                    int i20 = (i13 * 256) + i15;
                    float f12 = f9 + ((f10 - f9) * f7);
                    fArr[i20] = fArr[i20] + ((f12 + (((f11 + ((fArr2[i19 + 1] - f11) * f7)) - f12) * f8)) * f);
                    i15++;
                    z = z2;
                    i = 256;
                }
                i13++;
                i = 256;
            }
            i4++;
            i3 = 24576;
            i = 256;
        }
        int[] iArr2 = new int[i3];
        for (int i21 = 0; i21 < 96; i21++) {
            float sin = (float) Math.sin((i21 * 3.141592653589793d) / 95);
            for (int i22 = 0; i22 < 256; i22++) {
                int i23 = (i21 * 256) + i22;
                iArr2[i23] = Color.argb(Math.min(255, Math.round(Math.max(0.0f, (fArr[i23] / 1.875f) - 0.38f) * 1.9f * sin * 255.0f)), 210, 220, 225);
            }
        }
        this.fogBmp = Bitmap.createBitmap(iArr2, 256, 96, Bitmap.Config.ARGB_8888);
    }

    private void load(final int i) {
        if (this.bmp[i] == null) {
            boolean[] zArr = this.loading;
            if (zArr[i]) {
                return;
            }
            zArr[i] = true;
            final int i2 = this.generation;
            new Thread(new Runnable() { // from class: ru.stalker.anomaly.ZoneBackdrop$$ExternalSyntheticLambda0
                @Override // java.lang.Runnable
                public final void run() {
                    ZoneBackdrop.this.m1857lambda$load$1$rustalkeranomalyZoneBackdrop(i, i2);
                }
            }, "zone-backdrop").start();
        }
    }

    /* renamed from: lambda$load$1$ru-stalker-anomaly-ZoneBackdrop, reason: not valid java name */
    /* synthetic */ void m1857lambda$load$1$rustalkeranomalyZoneBackdrop(final int i, final int i2) {
        BitmapFactory.Options options = new BitmapFactory.Options();
        options.inScaled = false;
        if (Math.max(1, getWidth()) < 1300) {
            options.inSampleSize = 2;
        }
        final Bitmap decodeResource = BitmapFactory.decodeResource(getResources(), SCENES[i], options);
        post(new Runnable() { // from class: ru.stalker.anomaly.ZoneBackdrop$$ExternalSyntheticLambda1
            @Override // java.lang.Runnable
            public final void run() {
                ZoneBackdrop.this.m1856lambda$load$0$rustalkeranomalyZoneBackdrop(i2, i, decodeResource);
            }
        });
    }

    /* renamed from: lambda$load$0$ru-stalker-anomaly-ZoneBackdrop, reason: not valid java name */
    /* synthetic */ void m1856lambda$load$0$rustalkeranomalyZoneBackdrop(int i, int i2, Bitmap bitmap) {
        if (i == this.generation && this.running) {
            this.loading[i2] = false;
            this.bmp[i2] = bitmap;
            if (i2 == this.current && this.sceneStart == 0) {
                this.sceneStart = SystemClock.uptimeMillis();
            }
            invalidate();
        }
    }

    private void release() {
        this.generation++;
        removeCallbacks(this.tick);
        int i = 0;
        while (true) {
            Bitmap[] bitmapArr = this.bmp;
            if (i < bitmapArr.length) {
                bitmapArr[i] = null;
                this.loading[i] = false;
                i++;
            } else {
                this.sceneStart = 0L;
                return;
            }
        }
    }

    @Override // android.view.View
    protected void onAttachedToWindow() {
        super.onAttachedToWindow();
        update();
    }

    @Override // android.view.View
    protected void onDetachedFromWindow() {
        this.running = false;
        release();
        super.onDetachedFromWindow();
    }

    @Override // android.view.View
    protected void onWindowVisibilityChanged(int i) {
        super.onWindowVisibilityChanged(i);
        update();
    }

    private void update() {
        boolean z = getWindowVisibility() == 0 && isAttachedToWindow();
        if (z == this.running) {
            return;
        }
        this.running = z;
        if (z) {
            if (this.grainBmp == null) {
                makeTextures();
            }
            this.lastFrame = SystemClock.uptimeMillis();
            load(this.current);
            invalidate();
            return;
        }
        release();
    }

    @Override // android.view.View
    protected void onSizeChanged(int i, int i2, int i3, int i4) {
        float f = i;
        this.scrimLeft.setShader(new LinearGradient(0.0f, 0.0f, f * 0.66f, 0.0f, new int[]{-234551800, -1073412600, 1426392584, 329224}, new float[]{0.0f, 0.38f, 0.72f, 1.0f}, Shader.TileMode.CLAMP));
        float f2 = i2;
        this.scrimBottom.setShader(new LinearGradient(0.0f, f2, 0.0f, f2 * 0.42f, new int[]{-435944186, 1711539462, 263430}, new float[]{0.0f, 0.45f, 1.0f}, Shader.TileMode.CLAMP));
        this.vignette.setShader(new RadialGradient(f * 0.6f, f2 * 0.45f, Math.max(i, i2) * 0.78f, new int[]{0, 0, -1476395008}, new float[]{0.0f, 0.55f, 1.0f}, Shader.TileMode.CLAMP));
        this.lines.setColor(234881023);
        this.lines.setStrokeWidth(1.0f);
        int i5 = 0;
        while (true) {
            Bitmap[] bitmapArr = this.bmp;
            if (i5 >= bitmapArr.length) {
                break;
            }
            bitmapArr[i5] = null;
            this.loading[i5] = false;
            i5++;
        }
        if (this.running) {
            this.generation++;
            this.sceneStart = 0L;
            load(this.current);
        }
    }

    private float coverScale(Bitmap bitmap) {
        return Math.max(getWidth() / bitmap.getWidth(), getHeight() / bitmap.getHeight());
    }

    private void sceneMatrix(int i, float f) {
        Bitmap bitmap = this.bmp[i];
        int width = getWidth();
        int height = getHeight();
        float coverScale = coverScale(bitmap);
        float min = Math.min(1.0f, f / 19400.0f);
        float f2 = min * min * (3.0f - (min * 2.0f));
        float f3 = (0.07f * f2) + 1.06f;
        float[][] fArr = FOCUS;
        float width2 = fArr[i][0] * bitmap.getWidth() * coverScale;
        float height2 = fArr[i][1] * bitmap.getHeight() * coverScale;
        float f4 = width;
        float width3 = (f4 - (bitmap.getWidth() * coverScale)) / 2.0f;
        float height3 = (height - (bitmap.getHeight() * coverScale)) / 2.0f;
        float f5 = i % 2 == 0 ? -1.0f : 1.0f;
        this.m.setScale(coverScale, coverScale);
        this.m.postTranslate((f5 * f4 * 0.025f * (f2 - 0.5f)) + width3, height3);
        this.m.postScale(f3, f3, width3 + width2, height3 + height2);
    }

    private void mapFocus(int i) {
        float[] fArr = this.pt;
        float[][] fArr2 = FOCUS;
        fArr[0] = fArr2[i][0] * this.bmp[i].getWidth();
        this.pt[1] = fArr2[i][1] * this.bmp[i].getHeight();
        this.m.mapPoints(this.pt);
    }

    /* JADX WARN: Removed duplicated region for block: B:16:0x008c  */
    /* JADX WARN: Removed duplicated region for block: B:24:0x00cf  */
    /* JADX WARN: Removed duplicated region for block: B:27:0x00e4  */
    /* JADX WARN: Removed duplicated region for block: B:30:0x00ec  */
    /* JADX WARN: Removed duplicated region for block: B:47:0x00e6  */
    /* JADX WARN: Removed duplicated region for block: B:48:0x00a7  */
    @Override // android.view.View
    /*
        Code decompiled incorrectly, please refer to instructions dump.
        To view partially-correct add '--show-bad-code' argument
    */
    protected void onDraw(android.graphics.Canvas r25) {
        /*
            Method dump skipped, instructions count: 377
            To view this dump add '--comments-level debug' option
        */
        throw new UnsupportedOperationException("Method not decompiled: ru.stalker.anomaly.ZoneBackdrop.onDraw(android.graphics.Canvas):void");
    }

    private void drawScene(Canvas canvas, int i, long j, int i2, float f, float f2) {
        if (this.bmp[i] == null || i2 <= 0) {
            return;
        }
        sceneMatrix(i, j);
        this.paint.setAlpha(i2);
        canvas.drawBitmap(this.bmp[i], this.m, this.paint);
        mapFocus(i);
        getWidth();
        getHeight();
        int i3 = FX[i];
        if (i3 == 0) {
            float[] fArr = this.pt;
            drawSun(canvas, fArr[0], fArr[1], f, f2, -2252801);
            float[] fArr2 = this.pt;
            drawRays(canvas, fArr2[0], fArr2[1], f, f2);
            return;
        }
        if (i3 == 1) {
            float[] fArr3 = this.pt;
            drawEmission(canvas, fArr3[0], fArr3[1], j, f, f2);
        } else if (i3 == 2) {
            float[] fArr4 = this.pt;
            drawAnomaly(canvas, fArr4[0], fArr4[1], f, f2);
            drawFog(canvas, f, 0.55f * f2, 0.72f);
        } else {
            if (i3 != 3) {
                return;
            }
            float[] fArr5 = this.pt;
            drawSun(canvas, fArr5[0], fArr5[1], f, f2, -1259265);
            drawFog(canvas, f, f2, 0.48f);
        }
    }

    private void drawSun(Canvas canvas, float f, float f2, float f3, float f4, int i) {
        float height = getHeight() * ((((float) Math.sin(f3 * 0.7d)) * 0.02f) + 0.42f);
        int i2 = i & 16777215;
        this.glow.setShader(new RadialGradient(f, f2, height, new int[]{1879048192 | i2, 570425344 | i2, i2}, new float[]{0.0f, 0.35f, 1.0f}, Shader.TileMode.CLAMP));
        this.glow.setAlpha(Math.round(f4 * 255.0f));
        canvas.drawCircle(f, f2, height, this.glow);
    }

    private void drawRays(Canvas canvas, float f, float f2, float f3, float f4) {
        float f5 = f;
        float f6 = f2;
        float height = getHeight() * 1.3f;
        int i = 0;
        while (i < 6) {
            double d = f3;
            double d2 = i;
            double radians = Math.toRadians((i * 13) + 112 + (Math.sin((0.13d * d) + d2) * 3.0d));
            double radians2 = Math.toRadians((Math.sin((0.21d * d) + (1.7d * d2)) * 1.4d) + 2.2d);
            this.rayPath.reset();
            this.rayPath.moveTo(f5, f6);
            double d3 = radians - radians2;
            double d4 = height;
            this.rayPath.lineTo(f + ((float) (Math.cos(d3) * d4)), f2 + ((float) (Math.sin(d3) * d4)));
            double d5 = radians + radians2;
            this.rayPath.lineTo(f + ((float) (Math.cos(d5) * d4)), f2 + ((float) (Math.sin(d5) * d4)));
            this.rayPath.close();
            this.ray.setShader(new LinearGradient(f, f2, f + ((float) (Math.cos(radians) * d4)), f2 + ((float) (Math.sin(radians) * d4)), 820095231, 14788863, Shader.TileMode.CLAMP));
            this.ray.setAlpha(Math.round(255.0f * f4 * ((((float) Math.sin((d * 0.4d) + (d2 * 2.1d))) * 0.45f) + 0.55f)));
            canvas.drawPath(this.rayPath, this.ray);
            i++;
            f5 = f;
            f6 = f2;
            height = height;
        }
    }

    private void drawFog(Canvas canvas, float f, float f2, float f3) {
        if (this.fogBmp == null || f2 <= 0.0f) {
            return;
        }
        int width = getWidth();
        float height = getHeight();
        float f4 = 0.55f * height;
        float width2 = ((this.fogBmp.getWidth() * f4) / this.fogBmp.getHeight()) * 1.6f;
        int i = 0;
        while (i < 2) {
            float f5 = (((i == 0 ? 9.0f : 16.0f) * f) * getResources().getDisplayMetrics().density) % width2;
            float f6 = (height * f3) + (i * r2 * 0.12f);
            this.fog.setAlpha(Math.round(255.0f * f2 * (i == 0 ? 0.45f : 0.3f)));
            for (float f7 = -f5; f7 < width; f7 += width2) {
                canvas.save();
                canvas.translate(f7, f6);
                canvas.scale(width2 / this.fogBmp.getWidth(), f4 / this.fogBmp.getHeight());
                canvas.drawBitmap(this.fogBmp, 0.0f, 0.0f, this.fog);
                canvas.restore();
            }
            i++;
        }
    }

    private void drawAnomaly(Canvas canvas, float f, float f2, float f3, float f4) {
        double d = f3;
        float sin = (((float) Math.sin(2.3d * d)) * 0.2f) + 0.65f + (((float) Math.sin((d * 7.1d) + 1.2d)) * 0.15f);
        float f5 = 0.9f;
        float height = getHeight() * 0.32f * ((0.1f * sin) + 0.9f);
        this.glow.setShader(new RadialGradient(f, f2, height, new int[]{-2000265985, 682247904, 11159264}, new float[]{0.0f, 0.4f, 1.0f}, Shader.TileMode.CLAMP));
        float f6 = 255.0f * f4;
        this.glow.setAlpha(Math.round(sin * f6));
        canvas.drawCircle(f, f2, height, this.glow);
        float f7 = getResources().getDisplayMetrics().density;
        int i = 0;
        while (i < SPARKS) {
            float[] fArr = this.sl;
            float f8 = fArr[i];
            if (f8 > 0.0f) {
                fArr[i] = f8 - 0.033f;
                float[] fArr2 = this.sx;
                fArr2[i] = fArr2[i] + (this.svx[i] * 0.033f) + ((this.rnd.nextFloat() - 0.5f) * 3.0f * f7);
                float[] fArr3 = this.sy;
                fArr3[i] = fArr3[i] + (this.svy[i] * 0.033f);
                this.dot.setColor(-1656577);
                this.dot.setAlpha(Math.max(0, Math.min(255, Math.round(Math.min(1.0f, this.sl[i] * 2.0f) * f6))));
                canvas.drawCircle(this.sx[i], this.sy[i], (this.rnd.nextFloat() + 0.8f) * f7, this.dot);
            } else if (this.rnd.nextFloat() < 0.06f) {
                this.sx[i] = ((this.rnd.nextFloat() - 0.5f) * height * f5) + f;
                this.sy[i] = ((this.rnd.nextFloat() - 0.3f) * height * 0.5f) + f2;
                this.svx[i] = (this.rnd.nextFloat() - 0.5f) * 30.0f * f7;
                this.svy[i] = (-((this.rnd.nextFloat() * 60.0f) + 20.0f)) * f7;
                this.sl[i] = (this.rnd.nextFloat() * 0.8f) + 0.4f;
            }
            i++;
            f5 = 0.9f;
        }
    }

    private void drawEmission(Canvas canvas, float f, float f2, long j, float f3, float f4) {
        int width = getWidth();
        int height = getHeight();
        float sin = (((float) Math.sin(f3 * 1.1d)) * 0.5f) + 0.5f;
        float f5 = height;
        float f6 = f5 * 0.6f;
        this.glow.setShader(new RadialGradient(f, f2, f6, new int[]{1723281663, 582033663, 11608319}, new float[]{0.0f, 0.45f, 1.0f}, Shader.TileMode.CLAMP));
        float f7 = 255.0f * f4;
        this.glow.setAlpha(Math.round(((sin * 0.5f) + 0.5f) * f7));
        canvas.drawCircle(f, f2, f6, this.glow);
        long uptimeMillis = SystemClock.uptimeMillis();
        if (this.nextFlash == 0) {
            this.nextFlash = 1500 + uptimeMillis + this.rnd.nextInt(2500);
        }
        float f8 = 0.35f;
        if (uptimeMillis >= this.nextFlash) {
            this.flashAt = uptimeMillis;
            this.nextFlash = 3000 + uptimeMillis + this.rnd.nextInt(4500);
            makeBolt(width * ((this.rnd.nextFloat() * 0.5f) + 0.42f), 0.05f * f5, ((this.rnd.nextFloat() * 0.2f) + 0.35f) * f5);
        }
        long j2 = uptimeMillis - this.flashAt;
        if (j2 < 420) {
            if (j2 < 70) {
                f8 = 1.0f;
            } else if (j2 >= 140) {
                f8 = j2 < 210 ? 0.85f : 1.0f - ((j2 - 210) / 210.0f);
            }
            float f9 = getResources().getDisplayMetrics().density;
            int i = 0;
            while (i < 3) {
                this.bolt.setColor(i == 2 ? -264961 : -2716929);
                this.bolt.setStrokeWidth((i == 0 ? 9.0f : i == 1 ? 4.0f : 1.6f) * f9);
                this.bolt.setAlpha(Math.round(f7 * f8 * (i == 0 ? 0.12f : i == 1 ? 0.3f : 0.95f)));
                canvas.drawPath(this.boltPath, this.bolt);
                i++;
            }
            this.fill.setColor(-728833);
            this.fill.setAlpha(Math.round(70.0f * f4 * f8));
            canvas.drawRect(0.0f, 0.0f, width, f5, this.fill);
        }
    }

    private void makeBolt(float f, float f2, float f3) {
        this.boltPath.reset();
        this.boltPath.moveTo(f, f2);
        float f4 = (f3 - f2) / 11.0f;
        for (int i = 0; i < 11; i++) {
            f2 += f4;
            f += (this.rnd.nextFloat() - 0.5f) * f4 * 1.4f;
            this.boltPath.lineTo(f, f2);
            if (this.rnd.nextFloat() < 0.22f) {
                float f5 = f;
                float f6 = f2;
                for (int i2 = 0; i2 < 3; i2++) {
                    f5 += (this.rnd.nextFloat() - 0.3f) * f4;
                    f6 += 0.7f * f4;
                    this.boltPath.lineTo(f5, f6);
                }
                this.boltPath.moveTo(f, f2);
            }
        }
    }

    private void drawMotes(Canvas canvas, float f, float f2) {
        int width = getWidth();
        int height = getHeight();
        float f3 = getResources().getDisplayMetrics().density;
        int i = FX[this.current];
        this.dot.setColor(i == 1 ? -2187009 : i == 2 ? -1458177 : i == 3 ? -792838 : -1192961);
        for (int i2 = 0; i2 < MOTES; i2++) {
            float[] fArr = this.mx;
            fArr[i2] = fArr[i2] + (this.mvx[i2] * f * (i == 1 ? 3.0f : 1.0f));
            float[] fArr2 = this.my;
            float f4 = fArr2[i2] + (this.mvy[i2] * f);
            fArr2[i2] = f4;
            if (f4 < -0.05f || fArr[i2] > 1.05f) {
                seedMote(i2, false);
            }
            this.dot.setAlpha(Math.round(((((((float) Math.sin((f2 * 1.7d) + this.mp[i2])) * 0.5f) + 0.5f) * 0.65f) + 0.35f) * 120.0f));
            canvas.drawCircle(this.mx[i2] * width, this.my[i2] * height, this.ms[i2] * f3, this.dot);
        }
    }

    private void drawStatic(Canvas canvas, float f) {
        if (this.grainShader == null) {
            return;
        }
        int width = getWidth();
        int height = getHeight();
        this.gm.setScale(2.5f, 1.0f);
        this.gm.postTranslate(this.rnd.nextInt(400), this.rnd.nextInt(400));
        this.grainShader.setLocalMatrix(this.gm);
        this.grain.setShader(this.grainShader);
        this.grain.setAlpha(Math.round(70.0f * f));
        float f2 = width;
        float f3 = height;
        canvas.drawRect(0.0f, 0.0f, f2, f3, this.grain);
        this.fill.setColor(-1);
        for (int i = 0; i < 5; i++) {
            float nextFloat = this.rnd.nextFloat() * f3;
            float nextFloat2 = ((this.rnd.nextFloat() * 10.0f) + 2.0f) * getResources().getDisplayMetrics().density;
            this.fill.setAlpha(Math.round(28.0f * f));
            canvas.drawRect(0.0f, nextFloat, f2, nextFloat + nextFloat2, this.fill);
        }
    }
}
