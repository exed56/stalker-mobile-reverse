package ru.stalker.hub;

import android.content.Context;
import android.graphics.BitmapFactory;
import android.graphics.Canvas;
import android.graphics.Color;
import android.graphics.ColorFilter;
import android.graphics.LinearGradient;
import android.graphics.Paint;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.drawable.Drawable;
import android.view.View;
import android.widget.FrameLayout;
import android.widget.ImageView;
import android.widget.TextView;

/* loaded from: classes.dex */
public final class Skin {
    private Skin() {
    }

    public static int accent(String str) {
        str.hashCode();
        switch (str) {
            case "anomaly":
                return -30166;
            case "cs":
                return -12604929;
            case "ns":
                return -867792;
            case "ts":
                return -2506342;
            case "cop":
                return -50384;
            case "gamma":
                return -4601505;
            default:
                return -7536838;
        }
    }

    static int hero(String str) {
        str.hashCode();
        switch (str) {
            case "anomaly":
            case "gamma":
                return ru.stalker.soc.R.drawable.hub_hero_anomaly;
            case "cs":
                return ru.stalker.soc.R.drawable.hub_hero_cs;
            case "ns":
                return ru.stalker.soc.R.drawable.hub_hero_ns;
            case "ts":
                return ru.stalker.soc.R.drawable.hub_hero_ts;
            case "cop":
                return ru.stalker.soc.R.drawable.hub_hero_cop;
            default:
                return ru.stalker.soc.R.drawable.hub_hero_soc;
        }
    }

    static int blend(int i, int i2, float f) {
        float f2 = 1.0f - f;
        return Color.argb(Color.alpha(i), (int) ((Color.red(i) * f2) + (Color.red(i2) * f)), (int) ((Color.green(i) * f2) + (Color.green(i2) * f)), (int) ((Color.blue(i) * f2) + (Color.blue(i2) * f)));
    }

    public static int buttonText(String str, boolean z, boolean z2) {
        if (!z2) {
            return z ? -1715948376 : -2136431464;
        }
        if (z) {
            return blend(accent(str), -1, 0.45f);
        }
        return -1514280;
    }

    public static void styleButton(TextView textView, boolean z, String str) {
        float f = textView.getResources().getDisplayMetrics().density;
        textView.setBackground(new Plate(str, z, f));
        textView.setTextColor(buttonText(str, z, true));
        if (z) {
            textView.setShadowLayer(f * 6.0f, 0.0f, 0.0f, accent(str));
        } else {
            textView.setShadowLayer(f * 3.0f, 0.0f, 0.0f, -872415232);
        }
    }

    public static void drawPlate(Canvas canvas, Paint paint, RectF rectF, float f, boolean z, boolean z2, float f2, String str, float f3) {
        float f4;
        int accent = accent(str);
        Shader shader = paint.getShader();
        Paint.Style style = paint.getStyle();
        float strokeWidth = paint.getStrokeWidth();
        if (z) {
            int argb = Color.argb(240, Color.red(accent) / 5, Color.green(accent) / 5, Color.blue(accent) / 5);
            float f5 = 3.5f * f3;
            paint.setShader(null);
            paint.setStyle(Paint.Style.STROKE);
            float f6 = 2.0f;
            if (z2) {
                int i = 3;
                f4 = 0.0f;
                while (i >= 1) {
                    paint.setStrokeWidth(((i * f5) / 3.0f) + (f3 * f6));
                    paint.setColor((accent & 16777215) | (((int) (((4 - i) * 34) * ((0.5f * f2) + 1.0f))) << 24));
                    canvas.drawRoundRect(rectF, f, f, paint);
                    i--;
                    f6 = f6;
                }
            } else {
                f4 = 0.0f;
            }
            float f7 = f6;
            paint.setStyle(Paint.Style.FILL);
            paint.setShader(new LinearGradient(0.0f, rectF.top, 0.0f, rectF.bottom, blend(accent, argb, z2 ? f2 > f4 ? 0.55f : 0.7f : 0.9f), argb, Shader.TileMode.CLAMP));
            canvas.drawRoundRect(rectF, f, f, paint);
            paint.setShader(null);
            paint.setStyle(Paint.Style.STROKE);
            paint.setStrokeWidth(Math.max(1.5f, f3 * f7));
            if (!z2) {
                accent = blend(accent, -12566464, 0.6f);
            }
            paint.setColor(accent);
            canvas.drawRoundRect(rectF, f, f, paint);
        } else {
            paint.setShader(null);
            paint.setStyle(Paint.Style.FILL);
            paint.setColor(f2 > 0.0f ? -802805210 : -938733812);
            canvas.drawRoundRect(rectF, f, f, paint);
            paint.setStyle(Paint.Style.STROKE);
            paint.setStrokeWidth(Math.max(1.0f, f3));
            paint.setColor(f2 > 0.0f ? (accent & 16777215) | (-1442840576) : 1442840575);
            canvas.drawRoundRect(rectF, f, f, paint);
        }
        paint.setShader(shader);
        paint.setStyle(style);
        paint.setStrokeWidth(strokeWidth);
    }

    static final class Plate extends Drawable {
        private final float d;
        private final String game;
        private boolean pressed;
        private final boolean primary;
        private final Paint p = new Paint(1);
        private final RectF r = new RectF();
        private boolean enabled = true;

        @Override // android.graphics.drawable.Drawable
        public int getOpacity() {
            return -3;
        }

        @Override // android.graphics.drawable.Drawable
        public boolean isStateful() {
            return true;
        }

        Plate(String str, boolean z, float f) {
            this.game = str;
            this.primary = z;
            this.d = f;
        }

        @Override // android.graphics.drawable.Drawable
        public void draw(Canvas canvas) {
            Rect bounds = getBounds();
            float f = this.d * (this.primary ? 5.0f : 2.0f);
            this.r.set(bounds.left + f, bounds.top + f, bounds.right - f, bounds.bottom - f);
            Paint paint = this.p;
            RectF rectF = this.r;
            float f2 = this.d;
            Skin.drawPlate(canvas, paint, rectF, f2 * 8.0f, this.primary, this.enabled, this.pressed ? 1.0f : 0.0f, this.game, f2);
        }

        @Override // android.graphics.drawable.Drawable
        protected boolean onStateChange(int[] iArr) {
            boolean z = false;
            boolean z2 = false;
            for (int i : iArr) {
                if (i == 16842919) {
                    z = true;
                }
                if (i == 16842910) {
                    z2 = true;
                }
            }
            if (z == this.pressed && z2 == this.enabled) {
                return false;
            }
            this.pressed = z;
            this.enabled = z2;
            invalidateSelf();
            return true;
        }

        @Override // android.graphics.drawable.Drawable
        public boolean getPadding(Rect rect) {
            int round = Math.round((this.primary ? 5 : 2) * this.d);
            rect.set(round, round, round, round);
            return false;
        }

        @Override // android.graphics.drawable.Drawable
        public void setAlpha(int i) {
            this.p.setAlpha(i);
        }

        @Override // android.graphics.drawable.Drawable
        public void setColorFilter(ColorFilter colorFilter) {
            this.p.setColorFilter(colorFilter);
        }
    }

    public static View backdrop(Context context, String str) {
        FrameLayout frameLayout = new FrameLayout(context);
        frameLayout.setBackgroundColor(-16777216);
        ImageView imageView = new ImageView(context);
        imageView.setScaleType(ImageView.ScaleType.CENTER_CROP);
        BitmapFactory.Options options = new BitmapFactory.Options();
        options.inScaled = false;
        if (context.getResources().getDisplayMetrics().widthPixels < 1300) {
            options.inSampleSize = 2;
        }
        try {
            imageView.setImageBitmap(BitmapFactory.decodeResource(context.getResources(), hero(str), options));
        } catch (OutOfMemoryError unused) {
        }
        frameLayout.addView(imageView, new FrameLayout.LayoutParams(-1, -1));
        frameLayout.addView(new View(context) { // from class: ru.stalker.hub.Skin.1
            private final Paint sp = new Paint();

            @Override // android.view.View
            protected void onDraw(Canvas canvas) {
                int width = getWidth();
                int height = getHeight();
                canvas.drawColor(1291845632);
                float f = width;
                this.sp.setShader(new LinearGradient(0.0f, 0.0f, f, 0.0f, new int[]{Integer.MIN_VALUE, 268435456, 1073741824}, (float[]) null, Shader.TileMode.CLAMP));
                float f2 = height;
                canvas.drawRect(0.0f, 0.0f, f, f2, this.sp);
                float f3 = f2 * 0.55f;
                this.sp.setShader(new LinearGradient(0.0f, f3, 0.0f, f2, 0, -1291845632, Shader.TileMode.CLAMP));
                canvas.drawRect(0.0f, f3, f, f2, this.sp);
            }
        }, new FrameLayout.LayoutParams(-1, -1));
        return frameLayout;
    }
}
