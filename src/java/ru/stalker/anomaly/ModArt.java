package ru.stalker.anomaly;

import android.content.Context;
import android.graphics.Bitmap;
import android.graphics.BitmapFactory;
import android.graphics.BlurMaskFilter;
import android.graphics.Canvas;
import android.graphics.ColorFilter;
import android.graphics.LinearGradient;
import android.graphics.Matrix;
import android.graphics.Paint;
import android.graphics.Path;
import android.graphics.Rect;
import android.graphics.RectF;
import android.graphics.Shader;
import android.graphics.drawable.Drawable;
import android.graphics.drawable.GradientDrawable;
import android.util.LruCache;
import android.view.View;
import android.view.ViewGroup;
import java.io.InputStream;
import ru.stalker.anomaly.ModCheck;

/* loaded from: classes.dex */
final class ModArt {
    private static final LruCache<String, Bitmap> CACHE = new LruCache<String, Bitmap>(25165824) { // from class: ru.stalker.anomaly.ModArt.1
        /* JADX INFO: Access modifiers changed from: protected */
        @Override // android.util.LruCache
        public int sizeOf(String str, Bitmap bitmap) {
            return bitmap.getByteCount();
        }
    };

    ModArt() {
    }

    static Bitmap get(Context context, String str) {
        LruCache<String, Bitmap> lruCache = CACHE;
        Bitmap bitmap = lruCache.get(str);
        if (bitmap != null) {
            return bitmap;
        }
        try {
            InputStream open = context.getAssets().open("anomaly/mods/" + str + ".webp");
            try {
                Bitmap decodeStream = BitmapFactory.decodeStream(open);
                if (open != null) {
                    open.close();
                }
                if (decodeStream != null) {
                    lruCache.put(str, decodeStream);
                }
                return decodeStream;
            } finally {
            }
        } catch (Exception unused) {
            return null;
        }
    }

    static String tagIcon(String str) {
        str.hashCode();
        switch (str) {
            case "Анимации":
                return "cat_anims";
            case "Интерфейс":
                return "cat_ui";
            case "MCM":
                return "cat_mcm";
            case "DLTX":
                return "cat_dltx";
            case "DXML":
                return "cat_dxml";
            case "Звук":
                return "cat_sounds";
            case "Модели":
                return "cat_models";
            case "Оружие":
                return "cat_weapons";
            case "Тексты":
                return "cat_texts";
            case "Текстуры":
                return "cat_textures";
            case "Сценарии":
                return "cat_scripts";
            case "Шейдеры ПК":
                return "cat_shaders";
            default:
                return null;
        }
    }

    static String coverFor(ModCheck.Report report) {
        if (report == null) {
            return "cover_generic";
        }
        return report.tags.contains("Оружие") ? "cover_weapons" : (!report.tags.contains("Интерфейс") || report.scripts >= 5) ? (report.sounds <= report.textures || report.sounds <= report.scripts) ? (report.scripts <= 0 || report.scripts < report.textures / 20) ? (report.textures > 0 || report.shaders > 0) ? "cover_graphics" : "cover_generic" : "cover_gameplay" : "cover_sound" : "cover_ui";
    }

    static final class CoverView extends View {
        int bg;
        private Bitmap bmp;
        private final RectF clip;
        float dim;
        int fade;
        float focusX;
        private final Matrix m;
        private final Paint p;
        private final Path path;
        float radius;
        private final Paint shade;

        private static int alpha(int i, float f) {
            return (i & 16777215) | (((int) (f * 255.0f)) << 24);
        }

        CoverView(Context context, Bitmap bitmap) {
            super(context);
            this.p = new Paint(3);
            this.shade = new Paint();
            this.m = new Matrix();
            this.clip = new RectF();
            this.path = new Path();
            this.bg = -16053744;
            this.focusX = 0.5f;
            this.dim = 0.0f;
            this.bmp = bitmap;
        }

        void set(Bitmap bitmap) {
            this.bmp = bitmap;
            invalidate();
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            int width = getWidth();
            int height = getHeight();
            if (width == 0 || height == 0) {
                return;
            }
            if (this.radius > 0.0f) {
                this.path.reset();
                this.clip.set(0.0f, 0.0f, width, height);
                Path path = this.path;
                RectF rectF = this.clip;
                float f = this.radius;
                path.addRoundRect(rectF, f, f, Path.Direction.CW);
                canvas.save();
                canvas.clipPath(this.path);
            }
            canvas.drawColor(this.bg);
            if (this.bmp != null) {
                float f2 = width;
                float f3 = height;
                float max = Math.max(f2 / r4.getWidth(), f3 / this.bmp.getHeight());
                this.m.setScale(max, max);
                this.m.postTranslate((f2 - (this.bmp.getWidth() * max)) * this.focusX, (f3 - (this.bmp.getHeight() * max)) / 2.0f);
                canvas.drawBitmap(this.bmp, this.m, this.p);
            }
            float f4 = this.dim;
            if (f4 > 0.0f) {
                canvas.drawColor(((int) (f4 * 255.0f)) << 24);
            }
            int i = this.fade;
            if (i == 1) {
                Paint paint = this.shade;
                float f5 = width;
                int i2 = this.bg;
                paint.setShader(new LinearGradient(0.0f, 0.0f, f5, 0.0f, new int[]{i2, alpha(i2, 0.85f), alpha(this.bg, 0.2f), 0}, new float[]{0.0f, 0.3f, 0.62f, 1.0f}, Shader.TileMode.CLAMP));
                float f6 = height;
                canvas.drawRect(0.0f, 0.0f, f5, f6, this.shade);
                this.shade.setShader(new LinearGradient(0.0f, f6 * 0.6f, 0.0f, f6, 0, this.bg, Shader.TileMode.CLAMP));
                canvas.drawRect(0.0f, 0.0f, f5, f6, this.shade);
            } else if (i == 2) {
                float f7 = height;
                this.shade.setShader(new LinearGradient(0.0f, f7 * 0.35f, 0.0f, f7, 0, alpha(this.bg, 0.96f), Shader.TileMode.CLAMP));
                canvas.drawRect(0.0f, 0.0f, width, f7, this.shade);
            } else if (i == 3) {
                float f8 = width;
                this.shade.setShader(new LinearGradient(f8 * 0.5f, 0.0f, f8, 0.0f, 0, alpha(this.bg, 0.7f), Shader.TileMode.CLAMP));
                canvas.drawRect(0.0f, 0.0f, f8, height, this.shade);
            }
            if (this.radius > 0.0f) {
                canvas.restore();
            }
        }
    }

    static final class Ring extends View {
        private final Paint arc;
        String big;
        int color;
        private final Paint glow;
        private final RectF r;
        String small;
        private final Paint t1;
        private final Paint t2;
        private final Paint track;
        float value;

        Ring(Context context) {
            super(context);
            this.color = -7353510;
            this.big = "";
            this.small = "";
            Paint paint = new Paint(1);
            this.track = paint;
            Paint paint2 = new Paint(1);
            this.arc = paint2;
            Paint paint3 = new Paint(1);
            this.glow = paint3;
            Paint paint4 = new Paint(1);
            this.t1 = paint4;
            Paint paint5 = new Paint(1);
            this.t2 = paint5;
            this.r = new RectF();
            float f = context.getResources().getDisplayMetrics().density;
            paint.setStyle(Paint.Style.STROKE);
            float f2 = 7.0f * f;
            paint.setStrokeWidth(f2);
            paint.setColor(-14541014);
            paint2.setStyle(Paint.Style.STROKE);
            paint2.setStrokeWidth(f2);
            paint2.setStrokeCap(Paint.Cap.ROUND);
            paint3.setStyle(Paint.Style.STROKE);
            paint3.setStrokeWidth(13.0f * f);
            paint3.setStrokeCap(Paint.Cap.ROUND);
            paint4.setTypeface(SettingsWidgets.COND);
            paint4.setTextAlign(Paint.Align.CENTER);
            paint4.setColor(-1054478);
            paint4.setTextSize(20.0f * f);
            paint5.setTypeface(SettingsWidgets.COND);
            paint5.setTextAlign(Paint.Align.CENTER);
            paint5.setColor(-4608062);
            paint5.setTextSize(f * 8.5f);
            paint5.setLetterSpacing(0.08f);
            setLayerType(1, null);
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            float width = getWidth();
            float height = getHeight();
            float min = Math.min(width, height);
            float f = getResources().getDisplayMetrics().density * 10.0f;
            this.r.set(((width - min) / 2.0f) + f, ((height - min) / 2.0f) + f, ((width + min) / 2.0f) - f, ((min + height) / 2.0f) - f);
            canvas.drawArc(this.r, 0.0f, 360.0f, false, this.track);
            this.arc.setColor(this.color);
            this.glow.setColor((this.color & 16777215) | 1073741824);
            this.glow.setMaskFilter(new BlurMaskFilter(getResources().getDisplayMetrics().density * 8.0f, BlurMaskFilter.Blur.NORMAL));
            float max = Math.max(0.001f, Math.min(1.0f, this.value)) * 360.0f;
            canvas.drawArc(this.r, -90.0f, max, false, this.glow);
            canvas.drawArc(this.r, -90.0f, max, false, this.arc);
            float f2 = width / 2.0f;
            float f3 = height / 2.0f;
            canvas.drawText(this.big, f2, (this.t1.getTextSize() * 0.22f) + f3, this.t1);
            canvas.drawText(this.small, f2, f3 + (this.t1.getTextSize() * 0.22f) + (this.t2.getTextSize() * 1.5f), this.t2);
        }
    }

    static final class Hazard extends View {
        private final Paint p;

        Hazard(Context context) {
            super(context);
            this.p = new Paint(1);
        }

        @Override // android.view.View
        protected void onDraw(Canvas canvas) {
            int width = getWidth();
            int height = getHeight();
            float f = height;
            float f2 = f * 1.6f;
            this.p.setColor(-14014944);
            float f3 = width;
            canvas.drawRect(0.0f, 0.0f, f3, f, this.p);
            this.p.setColor(-1328975833);
            for (float f4 = -height; f4 < f3; f4 += f2) {
                Path path = new Path();
                path.moveTo(f4, f);
                float f5 = f4 + f;
                path.lineTo(f5, 0.0f);
                float f6 = f2 / 2.0f;
                path.lineTo(f5 + f6, 0.0f);
                path.lineTo(f6 + f4, f);
                path.close();
                canvas.drawPath(path, this.p);
            }
        }
    }

    static final class Frame extends Drawable {
        private final Bitmap b;
        private final float corner;
        private final int s;
        private final Paint p = new Paint(3);
        private final Rect src = new Rect();
        private final RectF dst = new RectF();

        @Override // android.graphics.drawable.Drawable
        public int getOpacity() {
            return -3;
        }

        Frame(Bitmap bitmap, float f, float f2) {
            this.b = bitmap;
            this.s = bitmap == null ? 0 : Math.round(Math.min(bitmap.getWidth(), bitmap.getHeight()) * f);
            this.corner = f2;
        }

        static Drawable of(Context context, String str, float f, float f2, int i) {
            Bitmap bitmap = ModArt.get(context, str);
            if (bitmap == null) {
                GradientDrawable gradientDrawable = new GradientDrawable();
                gradientDrawable.setColor(i);
                gradientDrawable.setCornerRadius(f2);
                return gradientDrawable;
            }
            return new Frame(bitmap, f, f2 * context.getResources().getDisplayMetrics().density);
        }

        private void part(Canvas canvas, int i, int i2, int i3, int i4, float f, float f2, float f3, float f4) {
            if (f3 <= f || f4 <= f2) {
                return;
            }
            this.src.set(i, i2, i3, i4);
            this.dst.set(f, f2, f3, f4);
            canvas.drawBitmap(this.b, this.src, this.dst, this.p);
        }

        @Override // android.graphics.drawable.Drawable
        public void draw(Canvas canvas) {
            if (this.b == null) {
                return;
            }
            Rect bounds = getBounds();
            int width = this.b.getWidth();
            int height = this.b.getHeight();
            float min = Math.min(this.corner, Math.min(bounds.width(), bounds.height()) / 2.0f);
            float f = bounds.left;
            float f2 = bounds.top;
            float f3 = bounds.right;
            float f4 = bounds.bottom;
            int i = this.s;
            float f5 = f + min;
            float f6 = f2 + min;
            part(canvas, 0, 0, i, i, f, f2, f5, f6);
            int i2 = this.s;
            float f7 = f3 - min;
            part(canvas, width - i2, 0, width, i2, f7, f2, f3, f6);
            int i3 = this.s;
            float f8 = f4 - min;
            part(canvas, 0, height - i3, i3, height, f, f8, f5, f4);
            int i4 = this.s;
            part(canvas, width - i4, height - i4, width, height, f7, f8, f3, f4);
            int i5 = this.s;
            part(canvas, i5, 0, width - i5, i5, f5, f2, f7, f6);
            int i6 = this.s;
            part(canvas, i6, height - i6, width - i6, height, f5, f8, f7, f4);
            int i7 = this.s;
            part(canvas, 0, i7, i7, height - i7, f, f6, f5, f8);
            int i8 = this.s;
            part(canvas, width - i8, i8, width, height - i8, f7, f6, f3, f8);
            int i9 = this.s;
            part(canvas, i9, i9, width - i9, height - i9, f5, f6, f7, f8);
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

    static final class Flow extends ViewGroup {
        int hGap;
        int vGap;

        Flow(Context context, int i, int i2) {
            super(context);
            this.hGap = i;
            this.vGap = i2;
        }

        @Override // android.view.View
        protected void onMeasure(int i, int i2) {
            int size = (View.MeasureSpec.getSize(i) - getPaddingLeft()) - getPaddingRight();
            int i3 = 0;
            int i4 = 0;
            int i5 = 0;
            int i6 = 0;
            for (int i7 = 0; i7 < getChildCount(); i7++) {
                View childAt = getChildAt(i7);
                if (childAt.getVisibility() != 8) {
                    childAt.measure(View.MeasureSpec.makeMeasureSpec(size, Integer.MIN_VALUE), View.MeasureSpec.makeMeasureSpec(0, 0));
                    int measuredWidth = childAt.getMeasuredWidth();
                    int measuredHeight = childAt.getMeasuredHeight();
                    if (i4 > 0 && i4 + measuredWidth > size) {
                        i5 += i6 + this.vGap;
                        i4 = 0;
                        i6 = 0;
                    }
                    int i8 = this.hGap;
                    i4 += measuredWidth + i8;
                    i3 = Math.max(i3, i4 - i8);
                    i6 = Math.max(i6, measuredHeight);
                }
            }
            setMeasuredDimension(View.MeasureSpec.getMode(i) == 1073741824 ? View.MeasureSpec.getSize(i) : getPaddingRight() + i3 + getPaddingLeft(), i5 + i6 + getPaddingTop() + getPaddingBottom());
        }

        @Override // android.view.ViewGroup, android.view.View
        protected void onLayout(boolean z, int i, int i2, int i3, int i4) {
            int paddingLeft = ((i3 - i) - getPaddingLeft()) - getPaddingRight();
            int i5 = 0;
            int i6 = 0;
            int i7 = 0;
            for (int i8 = 0; i8 < getChildCount(); i8++) {
                View childAt = getChildAt(i8);
                if (childAt.getVisibility() != 8) {
                    int measuredWidth = childAt.getMeasuredWidth();
                    int measuredHeight = childAt.getMeasuredHeight();
                    if (i5 > 0 && i5 + measuredWidth > paddingLeft) {
                        i6 += i7 + this.vGap;
                        i5 = 0;
                        i7 = 0;
                    }
                    childAt.layout(getPaddingLeft() + i5, getPaddingTop() + i6, getPaddingLeft() + i5 + measuredWidth, getPaddingTop() + i6 + measuredHeight);
                    i5 += measuredWidth + this.hGap;
                    i7 = Math.max(i7, measuredHeight);
                }
            }
        }
    }
}
