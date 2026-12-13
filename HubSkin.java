package ru.stalker.hub;

import android.content.res.Resources;
import android.graphics.Bitmap;
import android.graphics.BitmapShader;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorFilter;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.PixelFormat;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.LayerDrawable;
import java.util.Random;

/**
 * Общая «кожа» интерфейса: тёмная фактура с зерном, диагональный градиент и тонкая рамка.
 * Класс открытый, им пользуются экраны всех игр.
 */
public final class HubSkin {
    private static Bitmap grain;

    private HubSkin() {}

    public static float dp(float value) {
        return value * Resources.getSystem().getDisplayMetrics().density;
    }

    /** Мелкое зерно со случайными тёмными и светлыми точками и редкими царапинами. Бесшовное. */
    private static synchronized Bitmap grain() {
        if (grain == null) {
            final int n = 192;
            int[] px = new int[n * n];
            Random rnd = new Random(1986);
            for (int i = 0; i < px.length; i++) {
                float v = rnd.nextFloat();
                if (v < 0.42f) {
                    px[i] = Color.argb(10 + rnd.nextInt(34), 0, 0, 0);
                } else if (v > 0.80f) {
                    px[i] = Color.argb(6 + rnd.nextInt(16), 255, 244, 225);
                }
            }
            for (int k = 0; k < 26; k++) {
                int x = rnd.nextInt(n);
                int y = rnd.nextInt(n);
                int len = 5 + rnd.nextInt(18);
                boolean horizontal = rnd.nextBoolean();
                for (int j = 0; j < len; j++) {
                    int xx = (x + (horizontal ? j : j / 3)) % n;
                    int yy = (y + (horizontal ? j / 4 : j)) % n;
                    px[yy * n + xx] = Color.argb(34, 255, 240, 215);
                }
            }
            grain = Bitmap.createBitmap(px, n, n, Bitmap.Config.ARGB_8888);
        }
        return grain;
    }

    /** Рисует зерно внутри скруглённого прямоугольника. strength 0..255. */
    public static void drawGrain(Canvas canvas, RectF rect, float radius, int strength) {
        Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        p.setShader(new BitmapShader(grain(), Shader.TileMode.REPEAT, Shader.TileMode.REPEAT));
        p.setAlpha(strength);
        canvas.drawRoundRect(rect, radius, radius, p);
    }

    /** Базовая заливка панели: диагональный градиент от оливково-тёмного к тёплому чёрному. */
    public static void drawBase(Canvas canvas, RectF rect, float radius, int top, int bottom) {
        Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        p.setShader(new LinearGradient(rect.left, rect.top, rect.right, rect.bottom, top, bottom, Shader.TileMode.CLAMP));
        canvas.drawRoundRect(rect, radius, radius, p);
    }

    /** Светлый блик сверху и затемнение к нижнему краю. */
    public static void drawSheen(Canvas canvas, RectF rect, float radius) {
        Paint p = new Paint(Paint.ANTI_ALIAS_FLAG);
        p.setShader(new LinearGradient(0.0f, rect.top, 0.0f, rect.bottom,
                new int[]{0x16FFFFFF, 0x00FFFFFF, 0x00000000, 0x2E000000},
                new float[]{0.0f, 0.22f, 0.6f, 1.0f}, Shader.TileMode.CLAMP));
        canvas.drawRoundRect(rect, radius, radius, p);
    }

    /** Готовая панель: градиент + зерно + блик + тонкая светлая рамка. */
    public static Drawable panel(float radiusPx, int strokeColor, float strokePx) {
        return new Panel(radiusPx, strokeColor, strokePx, 0xF02B352B, 0xF00C0A08);
    }

    /** Та же панель, но с заданными цветами градиента (для разных оттенков экранов). */
    public static Drawable panel(float radiusPx, int strokeColor, float strokePx, int top, int bottom) {
        return new Panel(radiusPx, strokeColor, strokePx, top, bottom);
    }

    /** Фон целого экрана: глубокий градиент и зерно, без скруглений. */
    public static Drawable page() {
        return new Panel(0.0f, 0, 0.0f, 0xFA141A15, 0xFA0A0907);
    }

    /** Накладывает зерно и блик поверх любого фона (кнопки, карточки). */
    public static Drawable textured(Drawable base, float radiusPx) {
        return new LayerDrawable(new Drawable[]{base, new Overlay(radiusPx)});
    }

    private static final class Panel extends Drawable {
        private final float radius;
        private final int stroke;
        private final float strokePx;
        private final int top;
        private final int bottom;
        private final Paint line = new Paint(Paint.ANTI_ALIAS_FLAG);
        private final RectF r = new RectF();

        Panel(float radius, int stroke, float strokePx, int top, int bottom) {
            this.radius = radius;
            this.stroke = stroke;
            this.strokePx = strokePx;
            this.top = top;
            this.bottom = bottom;
            this.line.setStyle(Paint.Style.STROKE);
        }

        @Override
        public void draw(Canvas canvas) {
            Rect b = getBounds();
            float half = this.strokePx / 2.0f;
            this.r.set(b.left + half, b.top + half, b.right - half, b.bottom - half);
            drawBase(canvas, this.r, this.radius, this.top, this.bottom);
            drawGrain(canvas, this.r, this.radius, 255);
            drawSheen(canvas, this.r, this.radius);
            if (this.strokePx > 0.0f) {
                this.line.setStrokeWidth(this.strokePx);
                this.line.setColor(this.stroke);
                canvas.drawRoundRect(this.r, this.radius, this.radius, this.line);
            }
        }

        @Override public void setAlpha(int alpha) { }
        @Override public void setColorFilter(ColorFilter filter) { }
        @Override public int getOpacity() { return PixelFormat.TRANSLUCENT; }
    }

    private static final class Overlay extends Drawable {
        private final float radius;
        private final RectF r = new RectF();

        Overlay(float radius) {
            this.radius = radius;
        }

        @Override
        public void draw(Canvas canvas) {
            this.r.set(getBounds());
            float rad = Math.min(this.radius, Math.min(this.r.width(), this.r.height()) / 2.0f);
            drawGrain(canvas, this.r, rad, 200);
            drawSheen(canvas, this.r, rad);
        }

        @Override public void setAlpha(int alpha) { }
        @Override public void setColorFilter(ColorFilter filter) { }
        @Override public int getOpacity() { return PixelFormat.TRANSLUCENT; }
    }
}
